#!/usr/bin/env python3

import argparse
import os
import shutil
import subprocess
import sys


parser = argparse.ArgumentParser(description='Clock & Reset Run Script Options')
parser.add_argument('-t', type=str, default='ClockResetBaseTest', help='Enter Clock Reset testname')
parser.add_argument('--sim', choices=['svpp', 'questa'], default='svpp', help='Simulator backend (default: svpp)')
parser.add_argument('--comp', action='store_true', help='Compile/check only')
parser.add_argument('--lint', action='store_true', help='Run svlang lint (default + conformance)')
parser.add_argument('--clean', action='store_true', help='Clean generated logs and artifacts')
parser.add_argument('--gui', action='store_true', help='Launch GUI waveform/workbench')
parser.add_argument('--vcd', type=str, default='clock_reset.vcd', help='VCD waveform output path (svpp)')
parser.add_argument('--junit', type=str, default='', help='Optional JUnit XML output path (svpp)')
args = parser.parse_args()


def run_cmd(cmd):
    print('+', ' '.join(cmd))
    res = subprocess.run(cmd)
    if res.returncode != 0:
        sys.exit(res.returncode)


def svpp_cmd():
    svpp_bin = shutil.which('sv++') or os.path.expanduser('~/.local/bin/sv++')
    cmd = [svpp_bin]
    if args.comp:
        cmd.append('check')
    cmd.extend(['-uvm', '-f', 'ClockReset.f', '--top', 'ClockResetGenerator'])
    if not args.comp:
        cmd.append(f'+UVM_TESTNAME={args.t}')
        if args.vcd:
            cmd.extend(['--vcd', args.vcd])
        if args.junit:
            cmd.extend(['--junit', args.junit])
    return cmd


def run_svpp():
    run_cmd(svpp_cmd())
    if args.gui and not args.comp:
        svpp_bin = shutil.which('sv++') or os.path.expanduser('~/.local/bin/sv++')
        target = args.vcd if args.vcd and os.path.exists(args.vcd) else 'ClockResetGenerator.sv'
        run_cmd([svpp_bin, '-gui', target])


def run_questa():
    run_cmd(['vlib', 'work'])
    run_cmd(['vmap', 'work', 'work'])
    run_cmd(['vlog', '-work', 'work', '-f', 'ClockReset.f', '+define+UVM_NO_DPI'])
    if not args.comp:
        if args.gui:
            run_cmd(['vsim', 'work.ClockResetGenerator', '-do', 'run -all;', '-sv_seed', 'random', f'+UVM_TESTNAME={args.t}'])
        else:
            run_cmd(['vsim', 'work.ClockResetGenerator', '-c', '-do', 'run -all; exit;', '-sv_seed', 'random', f'+UVM_TESTNAME={args.t}'])


def clean():
    for path in ['modelsim.ini', 'transcript', 'vsim.wlf', 'work', 'clock_reset.vcd', 'clock_reset.xml']:
        if os.path.isdir(path):
            shutil.rmtree(path)
        elif os.path.exists(path):
            os.remove(path)


def run_lint():
    svlang_bin = shutil.which('svlang') or os.path.expanduser('~/.local/bin/svlang')
    uvm_home = os.environ.get('UVM_HOME', os.path.expanduser('~/.local/share/svpp/uvm'))
    run_cmd([svlang_bin, 'lint', '--no-config', '--conformance',
             '-I', uvm_home, '-D', 'UVM_NO_DPI', f'{uvm_home}/uvm_pkg.sv',
             '-F', 'ClockReset.f', '-top', 'ClockResetGenerator'])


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

