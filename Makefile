NAME        = logistic_regression

PYTHON      	= python3
VENV        	= venv
VENV_PY     	= $(VENV)/bin/python
VENV_PIP    	= $(VENV)/bin/pip
TRAIN_DATA 		= datasets/dataset_train.csv
TEST_DATA 		= datasets/dataset_test.csv

TRAIN       = logreg_train.py
PREDICT     = logreg_predict.py
PRECISION   = logreg_precision.py
DESCRIBE    = describe.py
HISTOGRAM   = histogram.py
SCATTER     = scatter_plot.py
PAIR   		= pair_plot.py

ANALYSIS    = analysis.ipynb

SCATTER_PLOT        = scatter_plot.png
HISTOGRAM_PLOT      = histogram.png
PAIR_PLOT       	= pair_plot.png

all: train

# train needs matplotlib to save the picture, so it runs in the venv
train: install
	$(VENV_PY) $(TRAIN)

# predict and precision only use the Python standard library: no install needed
predict:
	$(PYTHON) $(PREDICT)

precision:
	$(PYTHON) $(PRECISION)

describe:
	$(PYTHON) $(DESCRIBE)

histogram: install
	$(VENV_PY) $(HISTOGRAM)

scatter_plot: install
	$(VENV_PY) $(SCATTER)

pair_plot: install
	$(VENV_PY) $(PAIR)

install: $(VENV)/.installed

$(VENV)/.installed: requirements.txt
	@command -v $(PYTHON) > /dev/null || { echo "python3 not found: sudo apt install python3 python3-venv"; exit 1; }
	$(PYTHON) -m venv $(VENV) || { echo "venv failed: sudo apt install python3-venv"; exit 1; }
	$(VENV_PIP) install --upgrade pip
	$(VENV_PIP) install -r requirements.txt
	touch $(VENV)/.installed

analysis: install
	$(VENV_PY) -m jupyter notebook $(ANALYSIS)

clean:
	rm -f $(SCATTER_PLOT) $(HISTOGRAM_PLOT) $(PAIR_PLOT)
	rm -rf __pycache__

fclean: clean
	rm -rf $(VENV)

re: fclean all

.PHONY: all train predict precision install analysis describe histogram scatter_plot pair_plot clean fclean re
