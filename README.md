# Local-Python-Environment-for-Jupyter-Notebook

This program automatically sets up and launches a local Python 3.11.8 environment with Jupyter Notebook.

⚠️ **Warning: this program is for Windows only.**

## How to install

1. Download the scripts using the *Code* button.
2. Extract *launch_jupyter_notebook.bat* and *requirements.txt* into the same folder. The Python environment will be created there.
3. Extract *Jupyter_exe.bat* at the root of your project. You can create as many copies as needed.
4. Run *Jupyter_exe.bat*. On the first execution, it will search for *launch_jupyter_notebook.bat*, then set up the environment before launching Jupyter Notebook.

This program is designed to work with a single file: *launch_jupyter_notebook.bat*. If needed, you can add Python packages to *requirements.txt*. Simply write the package name. You can find available packages on [PyPI](https://pypi.org/).
