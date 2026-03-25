import { homeLevelList, LevelBean } from "../model/MyData"
import { promptAction } from "@kit.ArkUI"

@Component
export default struct HomeListView {
  //一经选择的等级
  @State selectLevel: string = '还未选择'


  private scroller: Scroller = new Scroller();
  @State currentOffset: number = 0;
  //@State selectLevel: string = '';




  build() {
    Column() {
      //Row() {
        Column() {
          Text('请选择难度等级')
            .fontSize(25)
            .fontWeight(FontWeight.Medium)
            .fontColor(Color.Black)

          Text(`(已选择的等级: ${this.selectLevel})`)
            .fontSize(18)
            .margin({
              top: 10
            })
            .fontColor(Color.Black)
        }
     // }
      //.alignSelf(ItemAlign.Start)
      //.justifyContent(FlexAlign.Center)
      //.alignItems(VerticalAlign.Center)
      //.margin({
        //top: 10,
        //right: 16,
        //left: 3,
        //bottom: 5
     // })

      // 列表
     /* List({ space: 12 }) {
        ForEach(homeLevelList, (item: LevelBean) => {
          ListItem() {
            Column() {
              Text(item.title)
                // .fontColor($r('app.color.main'))
                //.fontColor('#ff57a9ea')
                .fontColor('#ff2f99ec')
                .fontSize('18fp')
                .maxLines(1)
                .fontWeight(600)
              Text(item.des)
                .fontSize('14fp')
                //.fontColor($r('app.color.tint_main'))
                .fontColor('#c857a9ea')
                // .fontColor('#ff7e7b7b')
                // .fontColor('#ffffff')
                .margin({ top: 5 })
                .maxLines(2)
                .ellipsisMode(EllipsisMode.END)
            }
            .backgroundColor(item.bgColor)
            .height(90)
            .width('100%')
            .borderRadius(10)
            .padding(16)
            .alignItems(HorizontalAlign.Start)
            .onClick(()=>{
              promptAction.showToast({
                message: '选择成功',
                duration: 1000,
                bottom: '360vp'
              })
              this.selectLevel = item.title
            })
          }
          .margin({ left: '5vp', right: '5vp' })
        })
      }
      .listDirection(Axis.Horizontal) // 关键修改点：设置水平滚动方向)
      .width('95%')*/

//}

      Column() {
        Swiper() {
          ForEach(homeLevelList, (item: LevelBean) => {
            Column() {
              Text(item.title)
              // .fontColor($r('app.color.main'))
              //.fontColor('#ff57a9ea')
                .fontColor(Color.Black)
                .fontSize('20fp')
                .maxLines(1)
                .fontWeight(600)
              Text(item.des)
                .fontSize('16fp')
                //.fontColor($r('app.color.tint_main'))
                .fontColor('#ff001883')
                // .fontColor('#ff7e7b7b')
                // .fontColor('#ffffff')
                .margin({ top: 5 })
                .maxLines(2)
                .ellipsisMode(EllipsisMode.END)
            }
            .backgroundColor('#ffebf6f6')
            .height(90)
            .width('100%')
            .borderRadius(0)
            .padding(16)
            .alignItems(HorizontalAlign.Start)
            .onClick(()=>{
              promptAction.showToast({
                message: '选择成功',
                duration: 1000,
                bottom: '360vp'
          })
              this.selectLevel = item.title
        })
          })
        }
        .index(0) //初始化索引值
        .autoPlay(false) //自动播放
        //.interval(3000) //自动播放间隔时间，默认3000
        .loop(true) //是否开启循环
        .duration(1000) //切换的动画时长
        .itemSpace(5) //图片间隙，默认为0
        .indicator(false) //是否启用导航指示器，默认true
        .indicatorStyle({color: Color.Black})
        .borderRadius(6)
        .margin({top:0})
      }



      //.lanes(2) // 排列个数
    }
  }
}