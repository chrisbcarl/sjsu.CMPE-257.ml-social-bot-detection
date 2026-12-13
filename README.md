# sjsu.CMPE-257.ml-social-bot-detection
SJSU 2026F CMPE 257 - Scalable and Generalizable Social Bot Detection through Data Selection - implementation


# Paper
[Scalable and Generalizable Social Bot Detection through Data Selection](https://doi.org/10.1609/aaai.v34i01.5460)
- Kai-Cheng Yang
- Onur Varol
- Pik-Mai Hui
- Filippo Menczer


# Conclusions
- "No dataset can generalize well on other datasets."

    > CONFIRMED - `cresci-17` did not generalize well to `twibot-22`

- "Selection is a promising direction for dealing with noisy training data."

    > CONFIRMED - `cresci-17` could be data selected to improve generalizability.

    |Train      |Test                          |Model            |Features|Data Selection|AUC      |
    |---        |---                           |---              |---     |---           |---      |
    |`cresci-17`|`cresci-17` (cross-validation)|Random Forest    |20      |-             |0.998    |
    |`cresci-17`|`cresci-17` (cross-validation)|Random Forest    |16      |-             |0.994    |
    |`cresci-17`|`TwiBot-22` (unseen)          |Random Forest    |16      |$\times$      |**0.606**|
    |`cresci-17`|`TwiBot-22` (unseen)          |Random Forest    |16      |$\checkmark$  |**0.649**|
    |`cresci-17`|`TwiBot-22` (unseen)          |Linear Regression|16      |$\checkmark$  |**0.707**|


## Reports and Files
- [Proposal](./paper/proposal/project-proposal.pdf)
- [Presentation](./paper/presentation/final-presentation.pdf)
- [Report](./paper/final-report/final-report-257-carl_zepeda-silva.pdf)



# Setup
```bash
# request the data from the researchers
# extract each to ./data/twibot-22, ./data/cresci-17 respectively
poetry install  # python -m venv ./venv; source ./venv/bin/activate; pip install -r requirements
jupyter notebook ./classifier.ipynb
```

# Datasets
## cresci-17
- `Dr. Stefano Cresci <stefano.cresci@iit.cnr.it>`
    - [Dr. Stefano Cresci](https://stefanocresci.com/)
- [request/hosting](http://mib.projects.iit.cnr.it/dataset.html)
    - [data csv](https://afs.tools.iit.cnr.it/f/2e00752708/)
    - [data sql (MySQL)](https://afs.tools.iit.cnr.it/f/3d90027eb4/)

## TwiBot-22 / TwiBot-20
- `Shangbin Feng <shangbin@cs.washington.edu>`
    - [Shangbin Feng](https://bunsenfeng.github.io/)
- [google-group](https://groups.google.com/g/twibot_access)
    - [data json, TwiBot-22](https://drive.google.com/drive/u/1/folders/1YwiOUwtl8pCd2GD97Q_WEzwEUtSPoxFs)
    - [data json, TwiBot-20](https://drive.google.com/drive/u/1/folders/1YY_fFK-ZS0lFDvoLaijoCp0yQ1CnG33i)


# Authors
|Name             |Email                       |Github Username     |Contributions                                                     |
|---              |---                         |---                 |---                                                               |
|Chris Carl       |<chris.carl@sjsu.edu>       |chrisbcarl          |data acquisition, secondary implementation, presentation, paper-v2|
|Jehu Zepeda-Silva|<jehu.zepeda-silva@sjsu.edu>|jehuzepeda-silva-rgb|primary implementation, paper-v1                                  |
