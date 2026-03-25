import router from '@ohos.router';
import promptAction from '@ohos.promptAction';
import { AxiosResponse } from '@ohos/axios';

interface UserInterface {
  nickname?: string;
  avatarUrl?: string;
}

@Preview
@Component
export struct MineFragment {
  async aboutToAppear() {
  }

  build() {
    // 根容器改用Column垂直布局
    Column() {
      // 顶部用户信息区域
      Column() {
        // 头像
        Image($r('app.media.meinv'))
          .width(120)
          .height(120)
          .borderRadius(60)
          .margin({ top: 60, bottom: 20 })
          .onClick(() => {
          })

        // 用户名文本
        Text('User Name') // 建议给个默认文字方便预览
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          // [!code focus:start]
          .fontColor($r('app.color.text_primary')) // Color.Black -> 适配深色
        // [!code focus:end]
      }
      .width('100%')
      .height('35%')
      .backgroundImage($r('app.media.bg2'))
      .backgroundImageSize({ width: '100%', height: '100%' })
      .backgroundBlurStyle(BlurStyle.Regular)

      // 中间分隔空白
      Blank()
        .height(10)

      // 底部功能区域
      Column({ space: 15 }) {
        this.mineItemBuilder($r('app.media.huizhang'), '历史打分')
        Divider()
          .strokeWidth(1)
          // [!code focus:start]
          .color($r('app.color.divider')) // '#EEEEEE' -> 适配深色
        // [!code focus:end]
        this.mineItemBuilder($r('app.media.jihua'), '明日再战')
        Divider()
          .strokeWidth(1)
          .color($r('app.color.divider'))
        this.mineItemBuilder($r('app.media.yinsi'), '隐私政策')
        Divider()
          .strokeWidth(1)
          .color($r('app.color.divider'))
        this.mineItemBuilder($r('app.media.guanyu'), '关于我们')

        Blank()

        // 退出登录按钮
        Button('退出登录')
          .width('90%')
          .height(50)
          .fontSize(18)
          // [!code focus:start]
          .backgroundColor($r('app.color.bg_button_secondary')) // Color.Gray -> 适配深色
          .fontColor($r('app.color.text_on_primary')) // Color.White
          // [!code focus:end]
          .borderRadius(8)
          .margin({ bottom: 20 })
          .onClick(() => {
            router.back()
          })
      }
      .width('90%')
      .height('60%')
      .borderRadius(16)
      // [!code focus:start]
      .backgroundColor($r('app.color.card_bg')) // Color.White -> 适配深色
      .padding({ top: 30, left: 20, right: 20 })
      .shadow({ radius: 8, color: $r('app.color.shadow') }) // '#00000010' -> 适配深色
      // [!code focus:end]
    }
    .width('100%')
    .height('100%')
    // [!code focus:start]
    .backgroundColor($r('app.color.app_bg')) // '#F5F5F5' -> 适配深色
    // [!code focus:end]
  }

  @Builder
  mineItemBuilder(icon: Resource, title: string, callback?: () => void) {
    Row({ space: 15 }) {
      Image(icon)
        .width(28)
        .height(28)
      // [!code focus:start]
      // 建议：如果是单色图标，添加 fillColor 确保深色模式可见
      // .fillColor($r('app.color.text_primary'))
      // [!code focus:end]
      Text(title)
        .fontSize(17)
        .height(28)
        .fontWeight(FontWeight.Medium)
        // [!code focus:start]
        .fontColor($r('app.color.text_primary')) // 确保文字跟随系统变色
      // [!code focus:end]
      Blank()
      Image($r('app.media.ic_arrow_right'))
        .width(24)
        .height(24)
        .opacity(0.7)
        // [!code focus:start]
        .fillColor($r('app.color.text_tertiary')) // 确保箭头在深色模式下可见
      // [!code focus:end]
    }
    .width('100%')
    .height(50)
    .padding({ left: 5, right: 5 })
    .onClick(() => {
      callback && callback();
    })
  }
}