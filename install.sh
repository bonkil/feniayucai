#!/bin/bash

echo "🚀 Устанавливаем всё необходимое для WanVideo..."

# Переходим в папку с кастомными нодами
cd /workspace/ComfyUI/custom_nodes || { echo "❌ Папка не найдена! Возможно, ComfyUI в другом месте"; exit 1; }

# Клонируем все нужные ноды
echo "📦 Устанавливаем VideoHelperSuite..."
git clone https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite.git

echo "📦 Устанавливаем Frame-Interpolation..."
git clone https://github.com/Fannovel16/ComfyUI-Frame-Interpolation.git

echo "📦 Устанавливаем RES4LYF..."
git clone https://github.com/ClownsharkBatwing/RES4LYF.git

echo "📦 Устанавливаем rgthree-comfy..."
git clone https://github.com/rgthree/rgthree-comfy.git

# Устанавливаем библиотеки
echo "🐍 Устанавливаем sageattention..."
pip install sageattention==1.0.6

# Создаем симлинк для моделей (если нужно)
echo "🔗 Настраиваем пути к моделям..."
if [ -d "/ComfyUI/models" ]; then
    ln -sf /workspace/models /ComfyUI/models
    echo "✅ Симлинк создан"
else
    echo "⚠️ Папка /ComfyUI/models не найдена, пропускаем..."
fi

# Скачиваем модель Wan (опционально — раскомментируй если нужно)
# echo "⬇️ Скачиваем модель Wan 2.2..."
# cd /workspace/models/diffusion_models
# wget -O WAN2.2t2vLOWNOISEFP8.safetensors https://huggingface.co/icekiub/WAN-2.2-T2V-FP8-NON-SCALED/resolve/main/WAN2.2t2vLOWNOISEFP8.safetensors

echo "✅ Установка завершена!"
echo "🔄 Теперь перезапусти ComfyUI (кнопка Restart в интерфейсе RunPod)"
