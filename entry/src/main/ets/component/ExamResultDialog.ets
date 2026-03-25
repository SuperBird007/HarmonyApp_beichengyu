import StatItem from './StatItem';
import { promptAction, router } from '@kit.ArkUI';
import { emitter } from '@kit.BasicServicesKit';
import { convertMillisecondsToTime } from '../util/DateUtil';
import { Constants } from '../util/Constant';

@CustomDialog
export default struct ExamResultDialog {

  answeredCount: number = 0;
  rightCount: number = 0;
  timeUsed: number = 0;
  onResetPractice: () => void = () => {
  }
  onStartPractice: () => void = () => {
  }
  controller: CustomDialogController = new CustomDialogController({
    builder: ExamResultDialog()  // DialogController 用于控制当前弹窗
  })
  @StorageProp('token') token: string = '' // 与 PersistentStorage 中的 token 进行单向链接
  @StorageLink('currentTabIndex') currentTabIndex: number = 0;

  build() {
    Column({ space: 12 }) {
      Image($r('app.media.ic_close'))// 关闭
        .width(25)
        .height(25)
        .alignSelf(ItemAlign.End)
        // [!code focus:start]
        // 建议给图标加一个填充色，防止在深色模式下看不清黑色的叉
        .fillColor($r('app.color.text_secondary'))
        // [!code focus:end]
        .onClick(() => {
          this.controller.close()
          this.onResetPractice()
        })

      Column({ space: 12 }) {
        Image($r('app.media.guzhang'))
          .width('100%')
          .borderRadius(10)

        // 注意：请确保 StatItem 组件内部的 fontColor 属性类型也是 ResourceColor
        StatItem({
          icon: $r('app.media.ic_timer'),
          name: '用时',
          // [!code focus:start]
          fontColor: $r('app.color.text_primary') // Color.Black
          // [!code focus:end]
        }) {
          Text(convertMillisecondsToTime(this.timeUsed))
          // [!code focus:start]
            .fontColor($r('app.color.text_primary'))
          // [!code focus:end]
        }

        StatItem({
          icon: $r('app.media.ic_accuracy'),
          name: '准确率',
          // [!code focus:start]
          fontColor: $r('app.color.text_primary') // Color.Black
          // [!code focus:end]
        }) {
          Text((this.answeredCount === 0 ? 0 : this.rightCount / this.answeredCount * 100).toFixed() + '%')
          // [!code focus:start]
            .fontColor($r('app.color.text_primary'))
          // [!code focus:end]
        }

        StatItem({
          icon: $r('app.media.ic_count'),
          name: '个数',
          // [!code focus:start]
          fontColor: $r('app.color.text_primary') // Color.Black
          // [!code focus:end]
        }) {
          Text(this.answeredCount.toString())
          // [!code focus:start]
            .fontColor($r('app.color.text_primary'))
          // [!code focus:end]
        }

        Divider() // 分割线

        Row({ space: 30 }) {
          Button("再来一局")
            .controlButtonStyle({
              bg: Color.Transparent,
              // [!code focus:start]
              border: $r('app.color.border_primary'), // Color.Black
              font: $r('app.color.text_primary')      // Color.Black
              // [!code focus:end]
            })
            .onClick(() => {
              this.controller.close()
              this.onResetPractice() // 按下“再来一局”，重启测试
              this.onStartPractice() // 重启测试后，开始测试
            })

          // (你注释掉的代码如果要启用，也要记得把 Color.Black 换成 $r)
        }
      }
      // [!code focus:start]
      .backgroundColor($r('app.color.card_bg')) // Color.White
      // [!code focus:end]
      .width('100%')
      .padding(20)
      .borderRadius(10)

    }.backgroundColor(Color.Transparent)
    .width('80%')
  }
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