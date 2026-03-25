@Component
export default struct StatItem {
  icon: Resource = $r('app.media.icon');
  name: string = '';
  @BuilderParam statComp: () => void

  // [!code focus:start]
  // 修改点 1: 将类型从 Color 改为 ResourceColor
  // 修改点 2: 建议将默认值也改为资源引用（例如 text_primary），或者保持 Color.Black 也可以
  fontColor: ResourceColor = $r('app.color.text_primary')
  iconColor: ResourceColor = $r('app.color.text_secondary')
  // [!code focus:end]

  build() {
    Row({ space: 10 }) {
      Image(this.icon)
        .height(14)
        .width(14)
        // [!code focus:start]
        // 建议优化: 如果你的 icon 是单色图标（SVG），加上这个属性
        // 可以让图标颜色也自动跟随文字颜色变化（在深色模式下变白）
        .fillColor(this.iconColor)
      // [!code focus:end]

      Text(this.name)
        .fontWeight(FontWeight.Medium)
        .fontSize(14)
        .fontColor(this.fontColor)

      Blank()
      this.statComp()
    }
    .width('100%')
    .height(30)
  }
}