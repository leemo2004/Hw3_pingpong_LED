<img width="1337" height="566" alt="image" src="https://github.com/user-attachments/assets/a29cda83-a916-4f79-909b-2b3f4f60dc1b" />
乒乓球打
使用兩顆按鈕與八顆LED燈，LED燈左右移動，玩家要按下按鈕打擊或重新開始
提早按下按鈕或不按下按鈕都會讓對手得分，並在得分方顯示2進制分數

狀態機設計，定義了四種狀態
S0(右移)：LED右移
S1(左移)：LED左移
S2(左贏)：當右邊玩家提早打或漏接時，左邊玩家得分
S3(右贏)：當左邊玩家提早打或漏接時，右邊玩家得分
使用除頻過的時脈

設計模擬：左方發球 -> 右方接球 -> 左方接球 -> 右方提早打，左方得分並發球 -> 右方提早接球 -> 左方得分並發球 -> 右方接球 -> 左方漏接，右方得分
模擬結果： 展示影片：https://youtube.com/shorts/gR1YqBjpWh4?feature=share
