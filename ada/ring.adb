package body Ring is

   function Normalize (V : Integer) return Integer is
      Res : Integer := V mod N;
   begin
      if Res < 0 then
         Res := Res + N;
      end if;
      return Natural (Res);
   end Normalize;

   function Create (V : Integer) return Ring_Type is
   begin
      return (Value => Normalize(V));
   end Create;

   function To_Integer (R : Ring_Type) return Integer is
   begin
      return R.Value;
   end To_Integer;

   function Inverse (RR : Ring_Type) return Ring_Type is
      T : Integer := 0;
      NewT : Integer := 1;
      R : Integer := Integer (N);
      NewR : Integer := RR.Value;
      Q, Temp : Integer;
   begin
      while NewR /= 0 loop
         Q := R / NewR;

         Temp := T;
         T := NewT;
         NewT := Temp - Q * NewT;

         Temp := R;
         R := NewR;
         NewR := Temp - Q * NewR;
      end loop;

      if R > 1 then
         raise No_Inverse;
      end if;

      if T < 0 then
         T := T + Integer (N);
      end if;

      return Create(T);
   end Inverse;

   function "+" (A, B : Ring_Type) return Ring_Type is
   begin
      return Create(A.Value + B.Value);
   end "+";

   function "-" (A, B : Ring_Type) return Ring_Type is
   begin
      return Create(A.Value - B.Value);
   end "-";

   function "*" (A, B : Ring_Type) return Ring_Type is
   begin
      return Create(A.Value * B.Value);
   end "*";

   function "/" (A, B : Ring_Type) return Ring_Type is
      Inv : Integer := Inverse(B).Value;
   begin
      return Create(A.Value * Inv);
   end "/";

   procedure Add_Assign (A : in out Ring_Type; B : Ring_Type) is
   begin
      A := A + B;
   end;

   procedure Sub_Assign (A : in out Ring_Type; B : Ring_Type) is
   begin
      A := A - B;
   end;

   procedure Mul_Assign (A : in out Ring_Type; B : Ring_Type) is
   begin
      A := A * B;
   end;

   procedure Div_Assign (A : in out Ring_Type; B : Ring_Type) is
   begin
      A := A / B;
   end;

   function "=" (A, B : Ring_Type) return Boolean is
   begin
      return A.Value = B.Value;
   end;

   function "<" (A, B : Ring_Type) return Boolean is
   begin
      return A.Value < B.Value;
   end;

   function "<=" (A, B : Ring_Type) return Boolean is
   begin
      return A.Value <= B.Value;
   end;

   function ">" (A, B : Ring_Type) return Boolean is
   begin
      return A.Value > B.Value;
   end;

   function ">=" (A, B : Ring_Type) return Boolean is
   begin
      return A.Value >= B.Value;
   end;

end Ring;