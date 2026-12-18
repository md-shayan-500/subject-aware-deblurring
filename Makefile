# Create virtual environment, install dependencies, set up Jupyter kernel
setup:
	python3 -m venv venv
	. venv/bin/activate && pip install --upgrade pip && pip install -r requirements.txt && python -m ipykernel install --user --name=venv --display-name "Python (venv)"

# Freeze current environment into requirements.txt
freeze:
	. venv/bin/activate && pip freeze > requirements.txt

# Remove the virtual environment (cleanup)
clean:
	rm -rf venv
