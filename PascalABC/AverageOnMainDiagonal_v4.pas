program AverageOnMainDiagonal_v4;

var
  matrix: array[1..100, 1..100] of real;
  n, i, j: integer;
  sumMain, sumSec, avgMain, avgSec: real;

begin
  randomize;
  writeln('Enter the size of the square matrix (1..100):');
  readln(n);

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      matrix[i, j] := random(201) - 100;
      write(matrix[i, j]:6:0);
    end;
    writeln;
  end;

  sumMain := 0;
  sumSec := 0;
  for i := 1 to n do
  begin
    sumMain := sumMain + matrix[i, i];
    sumSec := sumSec + matrix[i, n - i + 1];
  end;

  avgMain := sumMain / n;
  avgSec := sumSec / n;

  writeln('Main diagonal average: ', avgMain:0:2);
  writeln('Secondary diagonal average: ', avgSec:0:2);
end.