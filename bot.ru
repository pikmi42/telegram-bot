import os
import logging
from telegram import Update
from telegram.ext import Application, MessageHandler, filters, ContextTypes

# Твои данные
BOT_TOKEN = "8297759214:AAGJjUUttHuvNd312eOfsKfQ2BeF25FbWqM"
YOUR_CHAT_ID = "7897380506"

logging.basicConfig(
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s',
    level=logging.INFO
)

async def handle_message(update: Update, context: ContextTypes.DEFAULT_TYPE):
    user = update.effective_user
    message = update.effective_message
    
    user_info = f"👤 Отправитель: @{user.username}\n🆔 ID: {user.id}\n📛 Имя: {user.first_name}"
    if user.last_name:
        user_info += f" {user.last_name}"

    try:
        if message.text:
            await context.bot.send_message(chat_id=YOUR_CHAT_ID, text=f"{user_info}\n\n📨 Сообщение:\n{message.text}")
        elif message.photo:
            await context.bot.send_photo(chat_id=YOUR_CHAT_ID, photo=message.photo[-1].file_id, caption=user_info)
        elif message.video:
            await context.bot.send_video(chat_id=YOUR_CHAT_ID, video=message.video.file_id, caption=user_info)
        elif message.voice:
            await context.bot.send_voice(chat_id=YOUR_CHAT_ID, voice=message.voice.file_id, caption=user_info)
        elif message.video_note:
            await context.bot.send_video_note(chat_id=YOUR_CHAT_ID, video_note=message.video_note.file_id)
            await context.bot.send_message(chat_id=YOUR_CHAT_ID, text=f"{user_info}\n🎥 Видеосообщение")
        
        await message.reply_text("✅ Ваше сообщение отправлено анонимно!")
        
    except Exception as e:
        logging.error(f"Ошибка: {e}")
        await message.reply_text("❌ Произошла ошибка при отправке")

def main():
    application = Application.builder().token(BOT_TOKEN).build()
    application.add_handler(MessageHandler(filters.ALL, handle_message))
    application.run_polling()

if __name__ == "__main__":
    main()