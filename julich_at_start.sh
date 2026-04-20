#!/bin/bash

SITE_PACKAGES="$(echo "${ENV_DIR}"/lib/python*/site-packages)"
export PYTHONPATH="${SITE_PACKAGES}:${PYTHONPATH}"
echo "PYTHONPATH now is $PYTHONPATH"

export LD_LIBRARY_PATH="${SITE_PACKAGES}/nvidia/nvjitlink/lib:${LD_LIBRARY_PATH}"
export LD_LIBRARY_PATH="${SITE_PACKAGES}/torch/lib:${LD_LIBRARY_PATH}"
export LD_LIBRARY_PATH="${SITE_PACKAGES}/nvidia/cuda_runtime/lib:${LD_LIBRARY_PATH}"
echo "LD_LIBRARY_PATH now is $LD_LIBRARY_PATH"

export PATH="${ENV_DIR}/bin:${PATH}"