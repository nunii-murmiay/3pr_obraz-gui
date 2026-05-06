import tkinter as tk


root = tk.Tk()
root.title("GUI из Docker")
root.geometry("500x250")

text = tk.Label(root, text="Нажми кнопку", font=("Arial", 14))
text.pack(pady=30)

tk.Button(
    root,
    text="Нажать",
    command=lambda: text.config(text="Поздравляю, вы сдали работу на 5!"),
    font=("Arial", 12),
).pack()

tk.Button(root, text="Закрыть", command=root.destroy).pack(pady=20)
root.mainloop()
