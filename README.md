# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names
Christian Trevino
Brandon Chacon 
## Summary
In this lab we made a simple memory system using demuxes, muxes, and d latches.
## Lab Questions

###  Why can we not just use structural Verilog to implement latches?
If we were to do that then it would result in an infiinte loop.
### What is the meaning of always @(*) in a sensitivity block?
It includes all input signals and the block will always be triggered when there is a change in inputs.
### What importance is memory to digital circuits?
Memory is important to be able to store data and build upon previous operations which allows for more complex problems to be solved.