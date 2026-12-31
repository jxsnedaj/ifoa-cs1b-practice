# A small actuarial employer invites employees to complete an employee satisfaction survey annually. For many years, the workforce worked full-time from the employer’s head office. However, following a recent pandemic, the employer adopted a hybrid working approach where employees now split their work time between home and the office. 
# The data below shows the survey results recorded pre-pandemic and post-pandemic for this workforce. A result of 100 indicates perfect satisfaction and 0 indicates complete dissatisfaction. 

pre.pandemic=c(45,67,89,35,55,49,71,36,28,12,40,61,26,42,58)
post.pandemic=c(91,75,81,75,68,69,87,85,93,77,67,71,88,70,90)

# The employer believes that employee satisfaction pre-pandemic is more variable compared to post-pandemic. 
# We now test the claim, at the 1% significance level, that employee satisfaction pre-pandemic has higher variance compared to that of post-pandemic.

#Null hypothesis: The variance of employee satisfaction pre-pandemic is equal to that of post-pandemic
#Alternative hypothesis: The variance of employee satisfaction pre-pandemic is greater to that of post-pandemic

var.test(pre.pandemic,post.pandemic,alternative="greater", conf.level=0.99)

# The p-value is 0.003591 and is less than 1%
# Therefore, we have sufficient evidence to reject the null hypothesis. It is reasonable to assume that the variance of employee satisfaction pre-pandemic is greater than that of post-pandemic
# It is assumed that the employee satisfaction results for pre-pandemic and post-pandemic are independent and normally distributed

# We now perform a suitable t-test at the 1% significance level under the null hypothesis that the two population means are equal.

# Null hypothesis: Population mean of pre-pandemic results are equal to that of post-pandemic results
# Alternative hypothesis: Population mean of pre-pandemic results are not equal to that of post-pandemic results

t.test(pre.pandemic,post.pandemic,paired = TRUE, conf.level=0.99)

# The p-value is 8.892e-05, and is less than 1%
# Therefore, we have sufficient evidence to reject the null hypothesis. It is reasonable to assume that the population mean employee satisfaction pre-pandemic results is not equal to that of post-pandemic results.

# In part (ii), we concluded that mean employee satisfaction pre-pandemic was not equal to post-pandemic levels, and observe that the post-pandemic mean employee satisfaction (79.13) is considerably higher than pre-pandemic mean employee satisfaction (47.6). Furthermore, from part (i)(a), we concluded that the variance of employee satisfaction was higher pre-pandemic. This suggests that employee satisfaction has changed, rather than remained unchanged as claimed by the CEO. Hybrid working seems to have increased employee satifaction, but may not necessarily be the only cause.

