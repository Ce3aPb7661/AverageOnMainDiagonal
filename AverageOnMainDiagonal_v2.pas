program AverageDiagonal;

var
  A: array[1..10, 1..10] of integer;
  n, i, j, sum: integer;
  average: real;

begin
  write('Введіть розмір масиву: ');
  readln(n);

  Randomize; // Ініціалізація генератора випадкових чисел

  sum := 0;

  writeln('Згенерований масив:');

  // Заповнення масиву випадковими числами
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      A[i, j] := Random(201) - 100; // Числа від -100 до 100

      write(A[i, j]:5); // Виведення елемента масиву

      // Перевірка головної діагоналі
      if i = j then
        sum := sum + A[i, j];
    end;
    writeln;
  end;

  // Обчислення середнього арифметичного
  average := sum / n;

  writeln;
  writeln('Середнє арифметичне головної діагоналі: ', average:0:2);
end.
