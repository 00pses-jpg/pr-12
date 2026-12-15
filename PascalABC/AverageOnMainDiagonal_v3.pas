program AverageOnMainDiagonal_v3;

var
  matrix: array[1..100, 1..100] of real;
  n, i, j: integer;
  sum, average: real;

begin
  randomize;
  repeat
    writeln('Enter the size of the square matrix (1..100):');
    readln(n);
  until (n >= 1) and (n <= 100);

  writeln('Generated matrix:');
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      matrix[i, j] := random(201) - 100;
      write(matrix[i, j]:6:0);
    end;
    writeln;
  end;

  sum := 0;
  write('Main diagonal elements: ');
  for i := 1 to n do
  begin
    write(matrix[i, i]:0:0, ' ');
    sum := sum + matrix[i, i];
  end;
  writeln;

  average := sum / n;
  writeln('Average: ', average:0:2);
end.