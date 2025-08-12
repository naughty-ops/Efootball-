usernames = ["jiji", "admin", "staff"]
common = [
    "123", "1234", "12345", "123456", "admin", "admin123",
    "@123", "@2024", "2024", "2025", "@gptc", "@teams", "#21", "!"
]

extra = [
    "password", "qwerty", "letmein", "welcome", "college2024",
    "teacher123", "gptc2024", "aknm123", "abc123", "user@123"
]

with open("passwords.txt", "w") as f:
    for user in usernames:
        for suffix in common:
            f.write(f"{user}{suffix}\n")
        for pattern in ["", "@", "#", "_"]:
            f.write(f"{user}{pattern}2024\n")
        f.write(f"{user}\n")
    for pw in extra:
        f.write(pw + "\n")