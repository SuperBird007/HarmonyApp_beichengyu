import { AnswerStatus } from '../../model/enums/AnswerStatus'
import { PracticeStatus } from '../../model/enums/PracticeStatus'
import { getRandomQuestions, Question } from '../../model/MyData'
import { promptAction } from '@kit.ArkUI'
import OptionButton from '../../component/OptionButton'
import StatItem from '../../component/StatItem'
import ResultDialog from '../../component/ExamResultDialog'

@Preview
@Component
export default struct PracticeFragment {
  @State practiceStatus: PracticeStatus = PracticeStatus.Stopped
  @State totalCount: number = 10 //
  @State questions: Question[] = getRandomQuestions(this.totalCount)
  @State currentIndex: number = 0
  @State answerStatus: AnswerStatus = AnswerStatus.Answering // 作答状态
  @State selectedOption: string = ''
  @State answeredCount: number = 0 // 已回答题目的数量
  @State rightCount: number = 0 // 回答正确题目的数量
  timerController: TextTimerController = new TextTimerController()
  timeUsed: number = 0
  dialogController: CustomDialogController = new CustomDialogController({
    builder: ResultDialog({
      answeredCount: this.answeredCount,
      rightCount: this.rightCount,
      timeUsed: this.timeUsed,
      onResetPractice: () => { // 重置测试的函数
        this.resetPractice()
      },
      onStartPractice: () => { // 开始测试的函数
        this.startPractice()
      }
    }),
    customStyle: true, // 允许使用自定义的弹窗样式
    autoCancel: false // 不允许点击遮障层退出
  })

  resetPractice() {
    this.questions = getRandomQuestions(this.totalCount)
    this.currentIndex = 0
    this.answeredCount = 0
    this.rightCount = 0
    this.timeUsed = 0
    this.timerController.reset()
    //this.answeredCount = AnswerStatus.Answering
    this.answerStatus = AnswerStatus.Answering
  }

  startPractice() {
    this.practiceStatus = PracticeStatus.Running
    // 启动定时器
    this.timerController.start()
  }

  pausePractice() {
    this.practiceStatus = PracticeStatus.Paused
    // 暂停定时器
    this.timerController.pause()
  }

  stopPractice() {
    this.practiceStatus = PracticeStatus.Stopped
    // 停止定时器
    this.timerController.pause()
    // 弹窗
    this.dialogController.open()
  }

  build() {
    Column() {
      Column() {
        // 准确率
        StatItem({
          icon: $r('app.media.ic_accuracy'),
          name: "准确率",
          // [!code focus:start]
          fontColor: $r('app.color.text_secondary'), // Color.Black
          iconColor: $r('app.color.icon_stat_active')
          // [!code focus:end]
        }) { // 自定义组件中只有一个 @BuilderParam，可以用大括号的方式传参
          Text((this.answeredCount === 0 ? 0 : this.rightCount / this.answeredCount * 100).toFixed() + '%')
            .width(100)
            .textAlign(TextAlign.Center)
            // [!code focus:start]
            .fontColor($r('app.color.text_primary'))
          // [!code focus:end]
        }

        // 进度
        StatItem({
          icon: $r('app.media.ic_progress'),
          name: "进度",
          // [!code focus:start]
          fontColor: $r('app.color.text_secondary'), // Color.Black
          iconColor: $r('app.color.icon_stat_active')
          // [!code focus:end]
        }) {
          Progress({ value: this.answeredCount, total: this.totalCount })// 进度条
            .width(100)
        }

        // 个数
        StatItem({
          icon: $r('app.media.ic_count'),
          name: "个数",
          // [!code focus:start]
          fontColor: $r('app.color.text_secondary'), // Color.Black
          iconColor: $r('app.color.icon_stat_active')
          // [!code focus:end]
        }) {
          Button(`${this.answeredCount}/${this.totalCount}`)
            .width(100)
            .height(25)
            // [!code focus:start]
            .backgroundColor($r('app.color.bg_button_disabled')) // '#EBEBEB'
            .fontColor($r('app.color.text_primary')) // Color.Black
            // [!code focus:end]
            .enabled(this.practiceStatus === PracticeStatus.Stopped)
            .onClick(() => {
              TextPickerDialog.show({
                // 文本选择器
                range: ['5', '10', '15', '20'],
                value: this.totalCount.toString(),
                onAccept: (result: TextPickerResult) => { // 选择了新的题目个数
                  this.totalCount = parseInt(result.value as string) // 更新题目个数
                  this.questions = getRandomQuestions(this.totalCount) // 获取新题目
                }
              })
            })
        }

        // 用时
        StatItem({
          icon: $r('app.media.ic_timer'),
          name: "用时",
          // [!code focus:start]
          fontColor: $r('app.color.text_secondary'), // Color.Black
          iconColor: $r('app.color.icon_stat_active')
          // [!code focus:end]
        }) {
          Row() {
            TextTimer({ controller: this.timerController })// 计时器组件
            // [!code focus:start]
              .fontColor($r('app.color.text_primary'))
              // [!code focus:end]
              .onTimer((utc, elapsedTime) => { // 计时器每次改变，都会出发 onTimer 事件
                this.timeUsed = elapsedTime
              })
          }.width(100)
          .justifyContent(FlexAlign.Center)
        }
      }.statBgStyle()


      // 题目
      Column() {
        Text(this.questions[this.currentIndex].word).wordStyle()
        //Text(this.questions[this.currentIndex].sentence).sentenceStyle()
      }

      // 选项
      Column({ space: 12 }) {
        // [!code focus:start]
        // 注意：OptionButton 是一个自定义组件
        // 你也需要用同样的方法去修改 OptionButton.ets 文件内部的样式
        // 才能让选项按钮完美适配深色模式
        // [!code focus:end]
        ForEach(this.questions[this.currentIndex].options, (option: string) => {
          OptionButton({
            option: option, // 选项字符串
            answer: this.questions[this.currentIndex].answer, // 正确答案字符串
            selectedOption: this.selectedOption,
            answerStatus: this.answerStatus
          })
            .enabled(this.answerStatus === AnswerStatus.Answering)// 作答中，按钮可用
            .onClick(() => {
              // 判断练习状态
              if (this.practiceStatus !== PracticeStatus.Running) {
                promptAction.showToast({ message: "请先点击开始测试" })
                return
              }

              // 判断正误
              this.selectedOption = option

              // 更新统计信息
              this.answeredCount++
              if (option === this.questions[this.currentIndex].answer) {
                this.rightCount++
              }

              // 切换题目
              this.answerStatus = AnswerStatus.Answered // 按下选项按钮，转换为已作答状态，选项按钮不可用
              if (this.currentIndex < this.questions.length - 1) { // 不是最后一题，切换题目
                setTimeout(() => { // 延时 1000ms 后，currentIndex 加 1，切换题目
                  this.currentIndex++
                  this.answerStatus = AnswerStatus.Answering
                }, 1000)
              } else { // 是最后一题，停止测试
                this.stopPractice()
              }
            })
        }, (option: string) => this.questions[this.currentIndex].word + '-' + option) // ForEach 的第三个参数，每当它改变的时候就重新渲染
      }

      Row({ space: 48 }) {
        Button('停止测试')
          .controlButtonStyle({
            // [!code focus:start]
            bg: Color.Transparent, // Color.Transparent
            border: this.practiceStatus === PracticeStatus.Stopped ? $r('app.color.border_disabled') : $r('app.color.border_primary'), // Color.Gray : Color.Black
            font: this.practiceStatus === PracticeStatus.Stopped ? $r('app.color.text_disabled') : $r('app.color.text_primary') // Color.Gray : Color.Black
            // [!code focus:end]
          })
          .enabled(this.practiceStatus !== PracticeStatus.Stopped)
          .onClick(() => {
            // 停止测试
            this.stopPractice()
          })

        Button(this.practiceStatus === PracticeStatus.Running ? '暂停测试' : '开始测试')
          .controlButtonStyle({
            bg: this.practiceStatus === PracticeStatus.Running ? $r('app.color.tint_main') : $r('app.color.main'),
            border: this.practiceStatus === PracticeStatus.Running ? $r('app.color.tint_main') : $r('app.color.main'),
            // [!code focus:start]
            font: $r('app.color.text_on_primary') // Color.White
            // [!code focus:end]
          })
          .stateEffect(false)
          .onClick(() => {
            if (this.practiceStatus === PracticeStatus.Running) {
              // 暂停测试
              this.pausePractice()
            } else {
              // 开始测试
              this.startPractice()
            }
          })
      }

    }
    .practiceBgStyle()
  }
}

@Extend(Column)
function practiceBgStyle() {
  .width('100%')
  .height('100%')
  // [!code focus:start]
  // 注意：backgroundImage 可能会和深色模式冲突
  // 如果 bg2 是一张浅色图片，在深色模式下会很刺眼
  // 建议1：为深色模式提供一张 bg2_dark
  // 建议2：此处只使用 .backgroundColor($r('app.color.app_bg'))
  // [!code focus:end]
  .backgroundColor($r('app.color.app_bg')) // 确保有底色
  //.backgroundImage($r('app.media.bg2'))
  .backgroundImageSize({ width: '100%', height: '100%' })
  .justifyContent(FlexAlign.SpaceEvenly)
}

@Styles
function statBgStyle() {
  .width('90%')
  .borderRadius(10)
  // [!code focus:start]
  .backgroundColor($r('app.color.card_bg')) // Color.White
  // [!code focus:end]
  .padding(20)
}

@Extend(Text)
function wordStyle() {
  .fontSize(25)
  .fontWeight(FontWeight.Bolder)
  // [!code focus:start]
  .fontColor($r('app.color.text_primary'))
  // [!code focus:end]
}

@Extend(Text)
function sentenceStyle() {
  .width('80%')
  .height(40)
  .fontSize(16)
  // [!code focus:start]
  .fontColor($r('app.color.text_secondary')) // '#9BA1A5'
  // [!code focus:end]
  .fontWeight(FontWeight.Medium)
  .textAlign(TextAlign.Center)
}

interface ControlButtonInterface {
  bg: ResourceColor;
  border?: ResourceColor;
  font: ResourceColor;
}

@Extend(Button)
function controlButtonStyle(color: ControlButtonInterface) {
  .fontSize(16)
  .borderWidth(1)
  .backgroundColor(color.bg)
  .borderColor(color.border)
  .fontColor(color.font)
}