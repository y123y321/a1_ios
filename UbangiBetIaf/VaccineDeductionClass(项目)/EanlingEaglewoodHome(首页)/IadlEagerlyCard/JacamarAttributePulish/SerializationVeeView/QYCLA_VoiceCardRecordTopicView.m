#define  ITEM_HEIGHT  kScaleWidth(27)
#define  LABEL_FONT   kGlobelRegularFont(11)

#import "QYCLA_VoiceCardRecordTopicView.h"
#import "QYCLA_FitFlowLayout.h"
#import "QYCLA_VoiceCardRecordModel.h"


@interface YZEVoiceCardRecordTopicCell : UICollectionViewCell

@property (nonatomic, weak) UILabel *qyParm_topicLabel;

@end


@implementation YZEVoiceCardRecordTopicCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        UILabel *qyParm_topicLabel = [[UILabel alloc] init];
        qyParm_topicLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_topicLabel.font = LABEL_FONT;
        qyParm_topicLabel.textColor = kColor(0xffffff);
        qyParm_topicLabel.backgroundColor = kRGBColor(0x000000, 0.2);
        [self.contentView addSubview:qyParm_topicLabel];
        self.qyParm_topicLabel = qyParm_topicLabel;
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceCardRecordTopicModel *)model {
 
    self.qyParm_topicLabel.text = [NSString stringWithFormat:@"#%@#", model.topic_name];

    if (model.isSelect == YES) {
        self.qyParm_topicLabel.backgroundColor = kRGBColor(0x000000, 0.5);
    } else {
        self.qyParm_topicLabel.backgroundColor = kRGBColor(0x000000, 0.2);
        
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_topicLabel.frame = self.bounds;
    [self.qyParm_topicLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_topicLabel.height * 0.5];
}

@end

@interface QYCLA_VoiceCardRecordTopicView ()<UICollectionViewDelegate, UICollectionViewDataSource, YZEFitFlowLayoutDelegate>

@property (nonatomic, weak) UICollectionView *qyParm_colletionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@end
static NSString *const reuseId = @"YZEVoiceCardRecordTopicCell";
@implementation QYCLA_VoiceCardRecordTopicView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    QYCLA_FitFlowLayout *qyParm_flowLayout = [[QYCLA_FitFlowLayout alloc] init];
    qyParm_flowLayout.delegate = self;
    qyParm_flowLayout.minimumLineSpacing = kScaleWidth(10);
    qyParm_flowLayout.minimumInteritemSpacing = kScaleWidth(5);
    qyParm_flowLayout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(0), 0, kScaleWidth(0));
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:qyParm_flowLayout];
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.delegate = self;
    collectionView.dataSource = self;
    [self addSubview:collectionView];
    self.qyParm_colletionView = collectionView;
    
    [collectionView registerClass:[YZEVoiceCardRecordTopicCell class] forCellWithReuseIdentifier:reuseId];

}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceCardRecordModel *)model {
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:model.topic];
    
    [self.qyParm_colletionView reloadData];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceCardRecordTopicCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    if (self.qyParm_selectIndexPath != nil && self.qyParm_selectIndexPath == indexPath) {
        
        YZEVoiceCardRecordTopicModel *origin = self.dataSourceArray[self.qyParm_selectIndexPath.item];
        
        origin.isSelect = NO;
        
        [collectionView reloadData];
        
        self.qyParm_selectIndexPath = nil;
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_topicViewDidSelectTopicId:)]) {
            [self.delegate qyFunc_topicViewDidSelectTopicId:@""];




        }
        
        return;
    }
    
    if (self.qyParm_selectIndexPath != nil) {
        
        
        YZEVoiceCardRecordTopicModel *origin = self.dataSourceArray[self.qyParm_selectIndexPath.item];
        
        origin.isSelect = NO;
    }
    
    YZEVoiceCardRecordTopicModel *newModel = self.dataSourceArray[indexPath.item];
    newModel.isSelect = YES;
    
    self.qyParm_selectIndexPath = indexPath;
    
    [collectionView reloadData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_topicViewDidSelectTopicId:)]) {
        [self.delegate qyFunc_topicViewDidSelectTopicId:newModel.topic_id];
    }
    
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    
    YZEVoiceCardRecordTopicModel *model = self.dataSourceArray[indexPath.item];
    return CGSizeMake(([[NSString stringWithFormat:@"#%@#", model.topic_name] qyFunc_sizeWithFont:LABEL_FONT].width + kScaleWidth(24)), ITEM_HEIGHT);
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_colletionView.frame = self.bounds;
    
}

@end









