export const bannerList: Array<Resource> = [
  $r('app.media.banner1'),
  $r('app.media.banner2'),
  $r('app.media.banner3')
]

export class LevelBean {
  title: string = '';
  des: string = '';
  bgColor: Resource = $r('app.color.level1_color');
}

export const homeLevelList: LevelBean[] = [
  {
    title: "童生",
    des: "此等成语浅显直白，如『画蛇添足』、『对牛弹琴』，初识文字者亦可明其意，乃蒙学启智之基。",
    bgColor: $r('app.color.level1_color')
  },
  {
    title: "秀才",
    des: "此等成语稍涉文理，似『刻舟求剑』、『掩耳盗铃』，需略通世情方能心领神会，恰如童生进学之阶。",
    bgColor: $r('app.color.level2_color')
  },
  {
    title: "举人",
    des: "此等成语蕴藉深意，若『胸有成竹』、『破釜沉舟』，非阅历世事不能参透其妙，犹赴京应试之才俊所必备。",
    bgColor: $r('app.color.level3_color')
  },
  {
    title: "进士",
    des: "此等成语精微玄奥，如『沆瀣一气』、『魑魅魍魉』，非博闻强识者难解其典，恰似金榜题名者的锦绣文章。",
    bgColor: $r('app.color.level4_color')
  },
  {
    title: "翰林",
    des: "此等成语古拙艰深，似『筚路蓝缕』、『耒耜之勤』，乃经史子集淬炼所得，宛如琼林宴上独占鳌头的渊博之士。",
    bgColor: $r('app.color.level5_color')
  }
]

export interface Question {
  word: string; //成语
  sentence: string; //例句
  options: string[]; //选项
  answer: string; //答案
}

//题库
export const questionData: Question[] = [
  {
    word: "形容经历种种艰难困苦",
    options: ["千山万水", "千军万马", "千言万语", "千辛万苦"],
    answer: "千辛万苦",
    sentence: "他千辛万苦才完成了这个项目"
  },
  {
    word: "比喻做了多余的事，反而有害无益",
    options: ["画蛇添足", "画龙点睛", "画饼充饥", "画地为牢"],
    answer: "画蛇添足",
    sentence: "这个解释已经很清楚了，再说就是画蛇添足了"
  },
  {
    word: "比喻眼光狭小，见识短浅",
    options: ["坐井观天", "落井下石", "井底之蛙", "临渴掘井"],
    answer: "坐井观天",
    sentence: "不要坐井观天，要多出去看看世界"
  },
  {
    word: "比喻死守经验，不知变通",
    options: ["守株待兔", "守口如瓶", "守身如玉", "守望相助"],
    answer: "守株待兔",
    sentence: "做事要灵活，不能守株待兔"
  },
  {
    word: "比喻珍贵而稀少的人或事物",
    options: ["凤毛麟角", "吹毛求疵", "羽毛未丰", "一毛不拔"],
    answer: "凤毛麟角",
    sentence: "像他这样的天才真是凤毛麟角"
  },
  {
    word: "比喻倚仗别人的权势来欺压人",
    options: ["狐假虎威", "狐朋狗友", "虎头蛇尾", "狼吞虎咽"],
    answer: "狐假虎威",
    sentence: "他不过是狐假虎威，没什么真本事"
  },
  {
    word: "比喻自己欺骗自己",
    options: ["掩耳盗铃", "震耳欲聋", "充耳不闻", "耳提面命"],
    answer: "掩耳盗铃",
    sentence: "你这样逃避问题，无异于掩耳盗铃"
  },
  {
    word: "比喻表面上爱好某事物，实际上并不真爱好",
    options: ["叶公好龙", "一叶知秋", "落叶归根", "枝繁叶茂"],
    answer: "叶公好龙",
    sentence: "他说喜欢冒险，其实是叶公好龙"
  },
  {
    word: "比喻办事刻板，拘泥而不知变通",
    options: ["刻舟求剑", "同舟共济", "破釜沉舟", "木已成舟"],
    answer: "刻舟求剑",
    sentence: "时代在变，我们不能刻舟求剑"
  },
  {
    word: "比喻出了问题以后想办法补救",
    options: ["亡羊补牢", "亡命之徒", "名存实亡", "生死存亡"],
    answer: "亡羊补牢",
    sentence: "现在亡羊补牢还为时不晚"
  },
  {
    word: "比喻违反事物发展的客观规律，急于求成",
    options: ["拔苗助长", "茁壮成长", "土生土长", "疯长不停"],
    answer: "拔苗助长",
    sentence: "教育孩子不能拔苗助长"
  },
  {
    word: "比喻一个人说话、行动前后抵触",
    options: ["自相矛盾", "自告奋勇", "矛盾重重", "锋芒毕露"],
    answer: "自相矛盾",
    sentence: "他的说法自相矛盾，难以让人信服"
  },
  {
    word: "比喻事情已成定局，无法挽回",
    options: ["覆水难收", "水到渠成", "山穷水尽", "如鱼得水"],
    answer: "覆水难收",
    sentence: "既然已经决定了，就覆水难收了"
  },
  {
    word: "比喻没有眼力，取舍不当",
    options: ["买椟还珠", "买卖兴隆", "还本付息", "珠光宝气"],
    answer: "买椟还珠",
    sentence: "只注重外表而忽略内涵，真是买椟还珠"
  },
  {
    word: "比喻目光短浅，缺乏远见",
    options: ["目光如豆", "目不转睛", "光彩夺目", "鼠目寸光"],
    answer: "鼠目寸光",
    sentence: "这种鼠目寸光的做法会害了公司"
  },
  {
    word: "比喻不必要的或缺乏根据的忧虑",
    options: ["杞人忧天", "忧心忡忡", "无忧无虑", "天塌地陷"],
    answer: "杞人忧天",
    sentence: "别杞人忧天了，事情没那么糟"
  },
  {
    word: "比喻行动和目的正好相反",
    options: ["南辕北辙", "改弦易辙", "如出一辙", "涸辙之鲋"],
    answer: "南辕北辙",
    sentence: "你的做法与目标南辕北辙"
  },
  {
    word: "比喻做力量做不到的事情，必然失败",
    options: ["螳臂当车", "螳螂捕蝉", "当仁不让", "势不可挡"],
    answer: "螳臂当车",
    sentence: "以卵击石，无异于螳臂当车"
  },
  {
    word: "比喻双方相持不下，而使第三者从中得利",
    options: ["鹬蚌相争", "相得益彰", "相辅相成", "鹬鸟捕食"],
    answer: "鹬蚌相争",
    sentence: "你们这样争吵，只会让别人渔翁得利"
  },
  {
    word: "比喻无本领的冒充有本领，次货冒充好货",
    options: ["滥竽充数", "不计其数", "心中有数", "滥竽之人"],
    answer: "滥竽充数",
    sentence: "这个团队里有人滥竽充数"
  }
]

//从题库中随机抽取n个题目
export function getRandomQuestions(count: number) {
  let length = questionData.length;

  let indexes: number[] = [];
  while (indexes.length < count) {
    let index = Math.floor(Math.random() * length);
    if (!indexes.includes(index)) {
      indexes.push(index)
    }
  }
  return indexes.map(index => questionData[index])
}