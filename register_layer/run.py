#!/usr/bin/env python3

import argparse
import os
import shutil
import subprocess
import sys

parser = argparse.ArgumentParser(description='UVM Register Layer Run Script (SV++)')
parser.add_argument('-t', type=str, default='test', help='UVM test name (default: test)')
parser.add_argument('--comp', action='store_true', help='Compile/check only')
parser.add_argument('--lint', action='store_true', help='Run svlang lint (default + conformance)')
parser.add_argument('--clean', action='store_true', help='Clean generated waveforms and reports')
parser.add_argument('--gui', action='store_true', help='Launch SV++ workbench GUI after run')
parser.add_argument('--vcd', type=str, default='register_layer.vcd', help='VCD output file')
parser.add_argument('--junit', type=str, default='', help='Optional JUnit XML output file')
args = parser.parse_args()


def run_cmd(cmd):
    print('+', ' '.join(cmd))
    res = subprocess.run(cmd)
    if res.returncode != 0:
        sys.exit(res.returncode)


def clean():
    for path in ['register_layer.vcd', 'register_layer.xml']:
        if os.path.exists(path):
            os.remove(path)


def run_lint():
    svlang_bin = shutil.which('svlang') or os.path.expanduser('~/.local/bin/svlang')
    uvm_home = os.environ.get('UVM_HOME', os.path.expanduser('~/.local/share/svpp/uvm'))
    run_cmd([svlang_bin, 'lint', '--no-config', '--conformance',
             '-I', uvm_home, '-D', 'UVM_NO_DPI', f'{uvm_home}/uvm_pkg.sv',
             '-F', 'reg_svpp.f', '-top', 'top'])


def main():
    if args.clean:
        clean()
        return
    if args.lint:
        run_lint()
        return
    svpp_bin = shutil.which('sv++') or os.path.expanduser('~/.local/bin/sv++')
    cmd = [svpp_bin]
    if args.comp:
        cmd.append('check')
    cmd.extend(['-uvm', '-f', 'reg_svpp.f', '--top', 'top'])
    if not args.comp:
        cmd.append(f'+UVM_TESTNAME={args.t}')
        if args.vcd:
            cmd.extend(['--vcd', args.vcd])
        if args.junit:
            cmd.extend(['--junit', args.junit])
    run_cmd(cmd)
    if args.gui and not args.comp:
        target = args.vcd if args.vcd and os.path.exists(args.vcd) else 'top/top.sv'
        run_cmd([svpp_bin, '-gui', target])


if __name__ == '__main__':
    main()
