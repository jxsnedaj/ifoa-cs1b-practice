# A large factory operates an automated packing line that fills individual packets of small sweets for a leading brand’s promotional product, Centenary Früte Gums. Each sweet packet should contain 100 sweets. The actual number of filled sweets per packet is known to follow approximately a normal distribution.
# A factory employee believes that each packet of sweets is not being filled with the correct number of sweets. A sample of 12 packets of sweets is taken and individual sweets counted, as summarised below: 
sweets <- c(99,95,103,100,102,92,100,93,97,101,96,98)
# The employee is asked by their manager to perform a t-test, at the 5% level, to determine if the sweet packet is being consistently under-filled with less than  100 sweets. 
# The employee has developed the code shown below. Their manager has reviewed the code and stated, ‘Your R code is incorrect in a number of ways, including comments and your data input for sweets, among other things.’ 

# > sweets <- c(99,95,103,100,102,92,100,93,97,101,96,88)
# # Alternative Hypotheses: the mean number of sweets is less than 100.
# > t.test(sweets, mu=90, alternative="two.sided", conf.level=0.99)
# One Sample t-test
# data:  sweets 
# t = 5.4811, df = 11, p-value = 0.0001916
# alternative hypothesis: true mean is not equal to 90
# 99 percent confidence interval: 
#   93.10578 101.22756
# sample estimates:
# mean of x
#  97.16667 
# # The p-value (0.0001916) is less than the 1% significance level.
# # We do not have sufficient evidence to reject the Null Hypothesis and  conclude the mean number of sweets is equal to mu = 90

# (i) Perform the correct test.

sweets <- c(99,95,103,100,102,92,100,93,97,101,96,98)

# Null hypothesis: The mean number of sweets is equal to 100.
# Alternative hypothesis: The mean number of sweets is less than 100.

t.test(sweets, mu=100, alternative="less", conf.level=0.95)

# The p-value, 0.03632 or 3.632%, is less than the 5% significance level.
# Therefore, we have sufficient evidence to reject the null hypothesis.
# We can conclude that the mean number of sweets is less than 100.

# (ii) Outline the corrections you have made, showing your input, code and conclusions clearly.
# 1. Final data point is incorrect; should be 98 instead of 88
# 2. Parameter mu should be equal to 100 under the Null Hypothesis
# 3. The test should be one-sided, not two sided. So, the code should have alternative = "less"
# 4. Confidence level should be 95% instead of 99%, so conf.level=0.95, not conf.level=0.99
# 5. The conclusioin given is not consistent with the size of the p-value

