program AverageDiagonal;

var
  A: array[1..10, 1..10] of integer;
  n, i, j, sum: integer;
  average: real;

begin
  write('Введіть розмір масиву: ');
  readln(n);

  sum := 0;

  writeln('Введіть елементи масиву:');

  for i := 1 to n do
    for j := 1 to n do
    begin
      read(A[i, j]);
      if i = j then
        sum := sum + A[i, j];
    end;

  average := sum / n;

  writeln('Середнє арифметичне головної діагоналі: ', average:0:2);
end.
