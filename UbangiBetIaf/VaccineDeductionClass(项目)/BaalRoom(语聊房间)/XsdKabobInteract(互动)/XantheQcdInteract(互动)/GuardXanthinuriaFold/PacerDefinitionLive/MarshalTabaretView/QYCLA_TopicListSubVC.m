
#import "QYCLA_TopicListSubVC.h"
#import <JXCategoryView.h>
#import "QYCLA_TopicModel.h"
#import "QYCLA_TopicListViewCell.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_TopicListSubVC ()<JXCategoryListContentViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource>
@property (strong, nonatomic) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *dataArray;
@property (nonatomic, strong) NSArray *qyParm_colorArray;

@end

@implementation QYCLA_TopicListSubVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupUI];
}

- (void)setupUI {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(165), kScaleWidth(110));

    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin16, 0, kWidth - kMargin16, self.view.height) collectionViewLayout:layout];
    collectionView.backgroundColor = [UIColor whiteColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_TopicListViewCell class] forCellWithReuseIdentifier:kHMD("WQWTopicListViewCell")];


    self.collectionView = collectionView;
    [self.view addSubview:collectionView];
    [collectionView whc_AutoSize:kMargin16 top:0 right:kMargin16 bottom:0];

}

- (void)getData {
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/getRoomTopicList") pamameters:@{kHMD("category_id"):self.category_id,@"room_id":self.roomId} qySucHandler:^(id  _Nonnull responseObject) {


        NSArray *arr = [[responseObject objectForKey:@"d"] objectForKey:@"list"];



        if (arr.count > 0) {
            NSArray *dataArr = [NSArray yy_modelArrayWithClass:[QYCLA_TopicModel class] json:[arr yy_modelToJSONString]];
            weakSelf.dataArray = dataArr;
            [weakSelf.collectionView reloadData];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}



- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArray.count;;
}
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    QYCLA_TopicListViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWTopicListViewCell") forIndexPath:indexPath];


    QYCLA_TopicModel *model = self.dataArray[indexPath.row];
    cell.qyParm_selectIcon.hidden = ![model.selected isEqualToString:@"Y"];



    
    cell.centerLab.text = model.room_topic_content;
    cell.qyParm_bgView.backgroundColor = self.qyParm_colorArray[arc4random()%self.qyParm_colorArray.count];
    return cell;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_TopicModel *model = self.dataArray[indexPath.row];
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("live/room/selectRoomTopic") pamameters:@{@"room_id":self.roomId,kHMD("room_topic_id"):model.room_topic_id} qySucHandler:^(id  _Nonnull responseObject) {


        model.selected = @"Y";



        [collectionView reloadItemsAtIndexPaths:@[indexPath]];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}




- (void)setCategory_id:(NSString *)category_id{
    _category_id = category_id;
    [self getData];
}


- (NSArray *)dataArray{
    if (!_dataArray) {
        _dataArray = @[];
    }
    return _dataArray;
}


- (UIView *)listView{
    return self.view;
}

- (NSArray *)qyParm_colorArray{
    if (!_qyParm_colorArray) {
        _qyParm_colorArray = @[kRGBColor(0x3EC6FF,0.15),kRGBColor(0xFF71B4,0.15),kRGBColor(0xFFCE37,0.15),kRGBColor(0xFF6B64,0.15)];
    }
    return _qyParm_colorArray;
}






@end
