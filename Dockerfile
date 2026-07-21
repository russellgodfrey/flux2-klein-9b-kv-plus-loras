# استفاده از ایمیج آماده‌ی ComfyUI به عنوان پایه
FROM yanwk/comfyui-boot:latest

# ۱. دسترسی روت برای آپدیت سیستم و نصب ابزار unzip
USER root
RUN apt-get update && apt-get install -y unzip && rm -rf /var/lib/apt/lists/*

# ۲. دانلود مدل‌های اصلی flux 2 klein
RUN cd /workspace/ComfyUI/models/diffusion_models && \
    wget -c https://huggingface.co/black-forest-labs/FLUX.2-klein-9b-kv-fp8/resolve/main/flux-2-klein-9b-kv-fp8.safetensors

# ۳. دانلود انکودر متنی
RUN cd /workspace/ComfyUI/models/text_encoders && \
    wget -c https://huggingface.co/Comfy-Org/vae-text-encorder-for-flux-klein-9b/resolve/main/split_files/text_encoders/qwen_3_8b_fp8mixed.safetensors

# ۴. دانلود فایل وائه
RUN cd /workspace/ComfyUI/models/vae && \
    wget -c https://huggingface.co/Comfy-Org/flux2-dev/resolve/main/split_files/vae/flux2-vae.safetensors

# ۵ و ۶. ورود به پوشه لوراها، دانلود تمامی لوراها و اجرای حلقه اکسترکت در یک مرحله
RUN cd /workspace/ComfyUI/models/loras && \
    wget -c https://huggingface.co/dx8152/Flux2-Klein-9B-Consistency/resolve/main/Flux2-Klein-9B-consistency-V2.safetensors && \
    wget --content-disposition "https://civitai.com/api/download/models/2612784?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2896490?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2679241?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2682771?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/3027858?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2960556?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2738283?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2835934?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2840130?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2939229?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2842888?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2903569?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2890279?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2744321?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2808657?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2794794?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2826436?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2793575?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2842960?token=6d9c01e24c1702bd2bb309777d846837" && \
    wget --content-disposition "https://civitai.com/api/download/models/2809996?token=6d9c01e24c1702bd2bb309777d846837" && \
    for file in *.zip; do \
        if [ -f "$file" ]; then \
            echo "Processing zip file: $file"; \
            unzip -q "$file" -d temp_extracted/; \
            find temp_extracted/ -type f -name "*.safetensors" -exec mv {} . \;; \
            rm -rf temp_extracted/ "$file"; \
        fi; \
    done

# برگرداندن دسترسی به یوزر اصلی (اختیاری ولی برای امنیت داکر توصیه میشه)
USER 1000
