#!/bin/bash

# مسار مجلد الأداة
ENVY_DIR="$HOME/envycontrol"

echo "------------------------------------------"
echo "   ASUS TUF GPU & Display Fix Tool"
echo "------------------------------------------"

# 1. التحقق من وجود المجلد، إذا لم يوجد يقم بتحميله
if [ ! -d "$ENVY_DIR" ]; then
    echo "[+] التحميل الأولي للأداة (EnvyControl)..."
    git clone https://github.com/bayasdev/envycontrol.git "$ENVY_DIR"
fi

# 2. عرض الخيارات للمستخدم
echo "اختر وضع كرت الشاشة المطلوب:"
echo "1) وضع NVIDIA (لتشغيل الشاشة الخارجية HDMI)"
echo "2) وضع Hybrid (توفير طاقة + استخدام الكرتين)"
echo "3) وضع Integrated (توفير أقصى للبطارية - يطفي النيفيديا)"
echo "4) الخروج"
read -p "أدخل رقم الخيار: " choice

case $choice in
    1)
        echo "[!] تفعيل وضع NVIDIA... الشاشة الخارجية ستعمل بعد إعادة التشغيل."
        sudo python3 -m envycontrol -s nvidia
        ;;
    2)
        echo "[!] تفعيل الوضع الهجين..."
        sudo python3 -m envycontrol -s hybrid
        ;;
    3)
        echo "[!] تفعيل كرت المعالج فقط..."
        sudo python3 -m envycontrol -s integrated
        ;;
    4)
        exit 0
        ;;
    *)
        echo "خيار غير صحيح."
        exit 1
        ;;
esac

# 3. سؤال المستخدم عن إعادة التشغيل
echo "------------------------------------------"
read -p "هل تريد إعادة تشغيل الجهاز الآن؟ (y/n): " reboot_choice
if [ "$reboot_choice" = "y" ]; then
    reboot
fi
