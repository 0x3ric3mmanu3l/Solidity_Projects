// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract ValueTypes{
    //1.BOOLEAN 
    //boolean is a binary variablea and its values are true or false
    bool public _bool = true;

    //boolean operators
    bool public _bool1 = !_bool; //logical NOT
    bool public _bool2 = _bool && _bool1;//logical AND
    bool public _bool3 = _bool || _bool1;//logical OR
    bool public _bool4 = _bool == _bool1;//Equality
    bool public _bool5 = _bool != _bool1;//Inequality
    /*operators for boolean type include
    ! - Logical NOT
    &&- Logical AND
    ||- Logical OR
    ==- Equality
    !=- Inequality
    
    1. Understanding Boolean (bool)
In Solidity, you declare a Boolean like this:
bool public isActive = true;


Let's break it down:
Code	Meaning
bool	The variable is a Boolean
public	Other contracts and users can read it
isActive	Name of the variable
true	Its initial value
Essentially, we're saying:

"Create a variable called isActive and set it to true."
2. Understanding Boolean Operators
Boolean operators allow us to perform different operations using true and false.

There are five important operators in your lesson.
A. NOT (!)
NOT simply reverses a Boolean value.
- If something is true, NOT makes it false.
- If something is false, NOT makes it true.
Example:
bool public isActive = true;

bool public isNotActive = !isActive;


Result:
isActive = true;
isNotActive = false;


Think of it as saying:

"Whatever the answer is, give me the opposite."
B. AND (&&)
AND means both conditions must be true for the final answer to be true.

Imagine a nightclub with two requirements:
1. You must have a ticket.
2. You must be 18 or older.
You can only enter if BOTH conditions are true.
Ticket	18 or older	Result
True	True	True
True	False	False
False	True	False
False	False	False
Solidity example:
bool public hasTicket = true;
bool public isAdult = true;

bool public canEnter = hasTicket && isAdult;


Result:
canEnter = true;


Why? Because both conditions are true.

Remember: AND = BOTH must be true.
C. OR (||)
OR means at least ONE condition must be true.

Imagine a website that allows you to log in using either:
1. Your email.
2. Your Google account.
You can log in if either option is valid.
Email valid	Google valid	Result
True	True	True
True	False	True
False	True	True
False	False	False
Solidity example:
bool public emailValid = true;
bool public googleValid = false;

bool public canLogin = emailValid || googleValid;


Result:
canLogin = true;


Why? Because at least one condition is true.

Remember: OR = AT LEAST ONE must be true.
D. EQUAL TO (==)
This checks whether two values are exactly the same.

Example:
bool public first = true;
bool public second = true;

bool public result = first == second;


Result:
result = true;


Because both values are true.

Another example:
bool public first = true;
bool public second = false;

bool public result = first == second;


Result:
result = false;


Remember: == asks, "Are these two values the same?"
E. NOT EQUAL TO (!=)
This checks whether two values are different.

Example:
bool public first = true;
bool public second = false;

bool public result = first != second;


Result:
result = true;


Because the two values are different.

Remember: != asks, "Are these two values different?"
3. Let's understand all five operators together
Here is a quick reference table:

| Operator | Meaning | Example | Result |
|---|---|---|---|
| ! | NOT | !true | false |
| && | AND | true && false | false |
| || | OR | true || false | true |
| == | Equal | true == true | true |
| != | Not equal | true != false | true |
4. Understanding your original Solidity code
Let's revisit your original example:
bool public _bool = true;

bool public _bool1 = !_bool;
bool public _bool2 = _bool && _bool1;
bool public _bool3 = _bool || _bool1;
bool public _bool4 = _bool == _bool1;
bool public _bool5 = _bool != _bool1;


Let's calculate everything:

Step 1: _bool is true.

Step 2: _bool1 = !_bool

NOT reverses true, so _bool1 becomes false.

Step 3: _bool2 = _bool && _bool1

true && false = false.

Step 4: _bool3 = _bool || _bool1

true || false = true.

Step 5: _bool4 = _bool == _bool1

true == false = false.

Step 6: _bool5 = _bool != _bool1

true != false = true.

Your final results:
Variable	Value
_bool	true
_bool1	false
_bool2	false
_bool3	true
_bool4	false
_bool5	true
5. What is Short-Circuit Evaluation?
This is the last part of your lesson.

Don't let the name intimidate you. It's actually quite simple.

Short-circuit evaluation means Solidity sometimes stops checking an expression once it already knows the final answer.

There are two cases:

Case 1: OR (||)

Imagine:
true || somethingElse


We already know the answer is true.

Why?

Because OR only needs ONE condition to be true.

Therefore, Solidity doesn't bother evaluating somethingElse.

Case 2: AND (&&)

Imagine:
false && somethingElse


We already know the answer is false.

Why?

Because AND requires BOTH conditions to be true.

Since the first condition is already false, the final answer cannot possibly be true.

Therefore, Solidity skips somethingElse.

This is called short-circuit evaluation.*/

//2.INTEGERS
//Integers in solidity include signed integers(int) and unsigned integers(uint) 
//It can store upto 256 bit integers or data units

int public _Int = -1;//includes negative numbers
uint public _Uint = 1;//unsigned integers
uint256 public _number = 888; //256 bit unsigned integer

/*commonly used integer operators include 
1.Inequality Operators (which return boolean )
<= , < ,== ,!= , >= ,>
2.Arithmetic Operators
+ , - , * , / , % (modulo) , ** (exponent)
*/
//integer operations
uint256 public _number1= _number + 1;
uint256 public _number2= _number - 1;
uint256 public _number3= _number * 2;
uint256 public _number4= _number / 2;
uint256 public _number5= _number %2;
uint256 public _number6= _number **2;
bool public _number7= _number > 2;


//3.ADDRESSES
/*
Addresses have the following 2 types 
1.address - Holds a 20 byte value ( size of an etherum address
2.address payable - Same as 'address' , but with additional members 'transfer' and 'send' to allow ETH Transfers
*/
//address
address public _address =  0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045;//vitalik.eth
address payable public _address1 = payable(_address);//address payable (can transfer funds & check balance)
//methods of address 
uint256 public balance = _address1.balance;

//4.FIXED SIZE BYTE ARRAYS


}