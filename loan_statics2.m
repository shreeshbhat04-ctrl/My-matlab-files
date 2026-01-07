reasons = {'Low Credit Score(35%)', 'High Liabilities(25%)', 'Unstable Job(15%)', 'Low Income(10%)', 'Bad Docs(8%)', 'Too Many Applications(7%)'};
percentages = [35, 25, 15, 10, 8, 7]; % Approximate weights
bar(percentages)
set(gca, 'XTickLabel', reasons)
ylabel('Rejection Contribution (%)')
title('Loan Rejection Reasons in India (2025)')
