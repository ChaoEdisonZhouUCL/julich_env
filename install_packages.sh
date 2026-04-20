uv pip install --no-cache-dir cmake packaging  # required for llm-foundry

uv pip install --no-cache-dir \
    torch==2.3.0 torchaudio==2.3.0 torchvision==0.18.0 \
    torchmetrics==1.3.2 torch-optimizer==0.3.0 \
    accelerate==0.25.0 \
    transformers \
    datasets==2.19.1 \
    einops==0.7.0 triton==2.3.0 \
    huggingface-hub \
    mosaicml==0.22.0 mosaicml-cli==0.6.23 mosaicml-streaming==0.7.5 \
    numpy==1.26.4 urllib3==1.26.18 psutil==5.9.8 packaging==24.0

uv pip install --no-cache-dir \
    fsspec==2023.6.0 mlflow==2.12.1 \
    pyarrow==15.0.2 pyarrow-hotfix==0.6 \
    sentencepiece==0.1.97 tenacity==8.3.0 \
    bs4==0.0.2 flash-attn==2.5.8 \
    pydantic==2.7.1 pydantic_core==2.18.2

uv pip install --no-cache-dir bitsandbytes came-pytorch

# lm-evaluation-harness (pinned to a specific commit for reproducibility)
git clone https://github.com/EleutherAI/lm-evaluation-harness.git \
    && cd lm-evaluation-harness/ \
    && uv pip install --no-cache-dir -e . \
    && cd ..

uv pip install --no-cache-dir peft==0.10.0

git clone https://github.com/ChaoEdisonZhouUCL/ISTA-DASLab-Optimizers.git \
    && cd ISTA-DASLab-Optimizers/ \
    && uv pip install --no-cache-dir -e . \
    && cd ..
