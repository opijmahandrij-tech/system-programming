# ЛР3. NASM і стек

Відкрийте папку LR3_NASM у VS Code з WSL або в уже налаштованому Dev Container.
Команди виконуються в терміналі Linux. Потрібні NASM, GCC, ld і make.

```bash
make
./build/group
./build/surname
printf '21\n' | ./build/fibonacci_c
printf '21\n' | ./build/fibonacci_asm
```

Очікуваний вивід — KI-251, KI-251 Opimakh і F(21) = 10946 в обох реалізаціях.
Збережіть `LR3_01_Terminal.png` із командами, збіркою та виводом.

У https://godbolt.org відкрийте мову C і вставте вміст fibonacci_original.c.
Окремо виберіть компілятор для x86-64 та для ARM64/AArch64, встановіть -O0.
Збережіть `LR3_02_x86-64.png` і `LR3_03_ARM64.png`. На кожному знімку
залиште назву компілятора, код C і асемблер, зокрема рекурсивні виклики
fibonacci. У папці comparison є локально згенеровані лістинги для звірки.
