import BannerView from "../../component/BannerView"
import HomeListView from "../../component/HomeListView"

@Preview
@Component
export default struct HomeFragment {
  //@State message: string = MyData.bottombeanList[0]

  build() {
    Scroll() {
      Column() {
        // 轮播图
        //BannerView()

        // 列表
        HomeListView()
      }
      .width('100%')
      .practiceBgStyle()
    }
    .scrollBar(BarState.Auto)
  }
}

@Extend(Column)
function practiceBgStyle() {
  .width('100%')
  .height('100%')
  .backgroundImage($r('app.media.bg2'))
  .backgroundImageSize({ width: '100%', height: '100%' })
  .justifyContent(FlexAlign.SpaceEvenly)
}