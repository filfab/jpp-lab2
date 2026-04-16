with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Ring;

procedure Test is

   package R is new Ring (7);
   use R;

   X, Y : Integer;
   A, B, C : Ring_Type;

begin
   Put("X: ");
   Get(X);
   Put("Y: ");
   Get(Y);

   A := Create(X);
   B := Create(Y);

   Put_Line("A =" & Integer'Image(To_Integer(A)) &
            " B =" & Integer'Image(To_Integer(B)));

   Put_Line("A + B =" & Integer'Image(To_Integer(A + B)));
   Put_Line("A - B =" & Integer'Image(To_Integer(A - B)));
   Put_Line("A * B =" & Integer'Image(To_Integer(A * B)));

   begin
      Put_Line("A / B =" & Integer'Image(To_Integer(A / B)));
   exception
      when No_Inverse =>
         Put_Line("No inverse.");
   end;

   Put("A < B: ");
   if A < B then
      Put_Line("true");
   else
      Put_Line("false");
   end if;
   Put("A = B: ");
   if A = B then
      Put_Line("true");
   else
      Put_Line("false");
   end if;
   Put("A > B: ");
   if A > B then
      Put_Line("true");
   else
      Put_Line("false");
   end if;

end Test;