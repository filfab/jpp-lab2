generic
   N : Positive;
package Ring is
   type Ring_Type is private;

   No_Inverse : exception;

   function Create (V : Integer) return Ring_Type;

   function To_Integer (R : Ring_Type) return Integer;

   function "+" (A, B : Ring_Type) return Ring_Type;
   function "-" (A, B : Ring_Type) return Ring_Type;
   function "*" (A, B : Ring_Type) return Ring_Type;
   function "/" (A, B : Ring_Type) return Ring_Type;

   procedure Add_Assign (A : in out Ring_Type; B : Ring_Type);
   procedure Sub_Assign (A : in out Ring_Type; B : Ring_Type);
   procedure Mul_Assign (A : in out Ring_Type; B : Ring_Type);
   procedure Div_Assign (A : in out Ring_Type; B : Ring_Type);

   function "="  (A, B : Ring_Type) return Boolean;
   function "<"  (A, B : Ring_Type) return Boolean;
   function "<=" (A, B : Ring_Type) return Boolean;
   function ">"  (A, B : Ring_Type) return Boolean;
   function ">=" (A, B : Ring_Type) return Boolean;

private
   type Ring_Type is record
      Value : Positive := 0;
   end record;
end Ring;