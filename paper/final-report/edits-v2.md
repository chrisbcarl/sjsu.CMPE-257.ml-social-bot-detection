# which the paper used, for training and TwiBot

We reproduce Yang et al. using two papers, both licenced and require written authorization by the proprietors to accesss. First is cresci-17, a dataset utilized in the original paper, and access granted through Dr. Stefano Cresci. Second is  TwiBot-22, a dataset not utilized in the original paper as test data, and access granted through Shangbin Feng.


# all 20 features come
Following Yang et al., all 20 features come from user profiles--not tweet content:

# The screen-name likelihood scores how “normal”

The screen-name likelihood scores how ``normal'' a username looks. We reproduced it to the best of our ability with principled reasoning. Chosing a smoothing factor $\alpha = 1$, and knowing that Twitter screen names can only use 63 characters (ASCII letters, digits and underscores), so the set of all grams $G$ has $\vert G \vert=63$. The number of possible bigrams ($n=2$), or pairs of neighboring characters, is $\alpha \times G^n = 3{,}969$. We count the total number of bigram occurances $c(b)$ in the set of reference usernames $U$ as $N$, and add smoothing factor $\alpha=1$ to every count so that unseen bigrams do not get a probability of zero. A username $u$'s likelihood $L(u)$ is the geometric mean of its bigram probabilities, which we compute using log-likelihood of $b_1, \dots, b_n$ to avoid round-off error. Random-looking names such as \texttt{xq7z\_k3} contain rare bigrams and get scores of near 0.
\begin{equation*}
  P(b) = (c(b) + \alpha) / (N + \alpha \times G^{n}),\qquad
  L(u) = \exp\!\Big(\frac{1}{n}\sum_{j=1}^{n}\log P(b_j)\Big)
\end{equation*}

# As a second model, we use logistic regression
As a second model, additional to the original paper by Yang et al., we include logistic regression

# also report precision, recall and F1
The paper reported only F1 due to its harmonic relationship between precision and recall, however we instead also directly report precision, recall and F1 at a threshold $t$, and address this in our critique of the original paper in Section~IV.D.

# Data selection trains a candidate model on every
Data selection trains a candidate model on every combination of the available training data and scores
each candidate on the other datasets via AUC. The candidate models are
Spearman ranked on each test (1 = best). Multiplying the ranks favors models that do well on every test, so Yang et al.\ reasoned that chosing the  smallest product of ranks generalize better. They gathered used 247 candidates models using their combinations of datasets and six tests and selected three candidates. Our attempt to replicate this high number of candidate models is described in Section~IV.
\begin{equation*}
  m^{*} = \arg\min_{m}\;\prod_{k}\text{rank}_k(m)
\end{equation*}


# TwiBot-22 was loaded separately
TwiBot-22 was loaded iteratively from its \texttt{user.json} file due to its large size.

# since it has no collection
since it has no \texttt{crawled\_at} field,



# results suggest a simpler or more regularized model
results suggest a simpler, less complex model like pre-pruned Random Forest