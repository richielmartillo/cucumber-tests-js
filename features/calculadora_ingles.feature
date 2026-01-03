# language: en

        Feature: Calculator
        To perform mathematical operations

        Background:
         Given I access the Calculator

        Scenario: Sum of two numbers
        
        When I add 2 + 3
        Then the result should be 5 


        Scenario: Sum of several numbers
        When I add 2 + 3
        Then the result should be 5


        Scenario: Sum of several numbers
        When I add 1 + 2 + 3 + 4 + 5
        Then the result should be 15

        Scenario: Sum of 10 numbers
        When I add the following numbers:
        | 1 |
        | 2 |
        | 3 |
        | 4 |
        | 5 |
        | 6 |
        | 7 |
        | 8 |
        | 9 |
        | 10 |
        Then the result should be 55
        

        Scenario: Sum of 20 numbers
        When I add the following numbers:
        | 1 |
        | 2 |
        | 3 |
        | 4 |
        | 5 |
        | 6 |
        | 7 |
        | 8 |
        | 9 |
        | 10 |
        | 11 |
        | 12 |
        | 13 |
        | 14 |
        | 15 |
        | 16 |
        | 17 |
        | 18 |
        | 19 |
        | 20 |
        Then the result should be 210

        Scenario: Sum with negative numbers
        When I add the following numbers:
        | number |
        | 10 |
        | -5 |
        | -3 |
Then the result should be 2


Scenario: Sum including zero
When I add the following numbers:
| number |
| 0 |
| 5 |
| 10 |
Then the result should be 15

Scenario Outline: Sum of two numbers
When I add <number1> + <number2>
Then the result should be <result>

Examples:
    | 2 | 2 | 2 |
    | 5 | 3 | 8 |
    | 10 | 15 | 25 |


    Scenario: Sum of multiple values provided by the user
    When I provided a list of numbers to add:
    | number | 
    | 4 |
    | 6 |
    | 10 |
    Then the system should display the result 20
