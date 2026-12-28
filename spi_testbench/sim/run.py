#!/usr/bin/env python3
#----------------------------------------------------------
# Start Date: 8 Apr 2020
# Author: Milan Kubavat
#
# Description: Python script to compile and run using
#              SV++ (default) or QuestaSim
#----------------------------------------------------------

import argparse
import os
import shutil
import subprocess
import sys

parser = argparse.ArgumentParser(description='SPI Testbench Run Script Options')
parser.add_argument('-t', type=str, default='spi_write_read_test', help='Enter SPI testname')
parser.add_argument('--sim', choices=['svpp', 'questa'], default='svpp', help='Simulator backend (default: svpp)')
parser.add_argument('--clean', action='store_true', help='Clean generated logs and artifacts')
parser.add_argument('--comp', action='store_true', help='Compile/check only')
parser.add_argument('--lint', action='store_true', help='Run svlang lint (default + conformance)')
parser.add_argument('--gui', action='store_true', help='GUI Simulation / waveform workbench')
parser.add_argument('--vcd', type=str, default='', help='VCD waveform output path (default: <test>.vcd)')
parser.add_argument('--junit', type=str, default='', help='Optional JUnit XML output path (svpp)')
args = parser.parse_args()


def run_cmd(cmd):
    print('+', ' '.join(cmd))
    res = subprocess.run(cmd)
    if res.returncode != 0:
        sys.exit(res.returncode)


def run_svpp():
    svpp_bin = shutil.which('sv++') or os.path.expanduser('~/.local/bin/sv++')
    vcd_path = args.vcd or f'{args.t}.vcd'
    cmd = [svpp_bin]
    if args.comp:
        cmd.append('check')
    cmd.extend(['-uvm', '-f', 'spi_svpp.f', '--top', 'top'])
    if not args.comp:
        cmd.append(f'+UVM_TESTNAME={args.t}')
        cmd.extend(['--vcd', vcd_path])
        if args.junit:
            cmd.extend(['--junit', args.junit])
    run_cmd(cmd)
    if args.gui and not args.comp:
        target = vcd_path if os.path.exists(vcd_path) else '../top/top.sv'
        run_cmd([svpp_bin, '-gui', target])


def run_questa():
    run_cmd(['vlib', 'work'])
    run_cmd(['vmap', 'work', 'work'])
    run_cmd(['vlog', '-work', 'work', '-f', 'spi_files.f', '+define+UVM_NO_DPI'])
    if not args.comp:
        if args.gui:
            run_cmd(['vsim', 'work.top', '-do', 'run -all;', '-sv_seed', 'random', f'+UVM_TESTNAME={args.t}'])
        else:
            run_cmd(['vsim', 'work.top', '-c', '-do', 'run -all; exit;', f'+UVM_TESTNAME={args.t}'])


def clean():
    for path in ['modelsim.ini', 'transcript', 'vsim.wlf', 'work',
                 'spi_base_test.vcd', 'spi_write_test.vcd', 'spi_write_read_test.vcd',
                 'spi_base_test.xml', 'spi_write_test.xml', 'spi_write_read_test.xml']:
        if os.path.isdir(path):
            shutil.rmtree(path)
        elif os.path.exists(path):
            os.remove(path)


def run_lint():
    svlang_bin = shutil.which('svlang') or os.path.expanduser('~/.local/bin/svlang')
    uvm_home = os.environ.get('UVM_HOME', os.path.expanduser('~/.local/share/svpp/uvm'))
    run_cmd([svlang_bin, 'lint', '--no-config', '--conformance',
             '-I', uvm_home, '-D', 'UVM_NO_DPI', f'{uvm_home}/uvm_pkg.sv',
             '-F', 'spi_svpp.f', '-top', 'top'])


def main():
    if args.clean:
        clean()
    elif args.lint:
        run_lint()
    elif args.sim == 'svpp':
        run_svpp()
    else:
        run_questa()


if __name__ == '__main__':
    main()

