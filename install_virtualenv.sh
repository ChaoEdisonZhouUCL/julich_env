echo ">>>>> Creating virtual environment \"${ENV_NAME}\" at \"${ENV_DIR}\" with uv (Python 3.11)"
uv venv --python 3.11 "${ENV_DIR}"
source "${ENV_DIR}/bin/activate"
