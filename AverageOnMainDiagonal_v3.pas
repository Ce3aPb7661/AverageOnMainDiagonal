program AverageDiagonal;

const
  MaxSize = 10;

var
  A: array[1..MaxSize, 1..MaxSize] of integer;
  n, i, j, sum: integer;
  average: real;

begin
  Randomize;

  writeln('====================================');
  writeln('   ПОШУК СЕРЕДНЬОГО АРИФМЕТИЧНОГО');
  writeln('       ГОЛОВНОЇ ДІАГОНАЛІ');
  writeln('====================================');

  // Введення та перевірка розміру масиву
  repeat
    write('Введіть розмір масиву (1-10): ');
    readln(n);
  until (n >= 1) and (n <= MaxSize);

  // Заповнення масиву випадковими числами
  writeln;
  writeln('Згенерований масив:');
  writeln;

  sum := 0;

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      A[i, j] := Random(201) - 100;
      write(A[i, j]:6);

      // Підрахунок суми головної діагоналі
      if i = j then
        sum := sum + A[i, j];
    end;
    writeln;
  end;

  // Виведення елементів головної діагоналі
  writeln;
  write('Головна діагональ: ');

  for i := 1 to n do
  begin
    write(A[i, i], ' ');
  end;

  // Обчислення середнього арифметичного
  average := sum / n;

  // Виведення результатів
  writeln;
  writeln('------------------------------------');
  writeln('Сума елементів діагоналі: ', sum);
  writeln('Кількість елементів: ', n);
  writeln('Середнє арифметичне: ', average:0:2);
  writeln('====================================');
  writeln('Програму завершено.');
end.
