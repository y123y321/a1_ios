
#import "QYCLA_VoiceRoomInfoListCell.h"


@implementation YZEVoiceRoomInfoListModel


@end


@interface YZEVoiceRoomInfoUserCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;

@end

@implementation YZEVoiceRoomInfoUserCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
        qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        [self.contentView addSubview:qyParm_avatarImageView];
        self.qyParm_avatarImageView = qyParm_avatarImageView;
        
    }
    return self;
}

- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomInfoUserModel *)model {
    
    if (model.is_add == YES) {
        self.qyParm_avatarImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_info_add")];

    } else {
        
        [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];

    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.bounds;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
}

@end



@interface QYCLA_VoiceRoomInfoListCell ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *qyParm_collctionView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) YZEVoiceRoomInfoListModel *qyParm_listModel;

@end

static NSString * const qyParm_listReuseId = @"QYCLA_VoiceRoomInfoListCell";
static NSString * const qyParm_userReuseId = @"YZEVoiceRoomInfoUserCell";
@implementation QYCLA_VoiceRoomInfoListCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomInfoListCell *cell = [tableView dequeueReusableCellWithIdentifier:qyParm_listReuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomInfoListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:qyParm_listReuseId];
    }
    
    return cell;
}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.backgroundColor = [UIColor clearColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
        
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xffffff);
    titleLabel.font = kGlobelMediumFont(14);
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(ITEM_WIDTH, ITEM_HEIGHT);
    layout.minimumLineSpacing = MIN_LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    
    
    UICollectionView *qyParm_collctionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    qyParm_collctionView.backgroundColor = [UIColor clearColor];
    qyParm_collctionView.dataSource = self;
    qyParm_collctionView.delegate = self;
    [qyParm_collctionView registerClass:[YZEVoiceRoomInfoUserCell class] forCellWithReuseIdentifier:qyParm_userReuseId];
    [qyParm_collctionView qyFunc_contentInsetAdjustmentBehavior];
    [self.contentView addSubview:qyParm_collctionView];
    self.qyParm_collctionView = qyParm_collctionView;
    
    
}


- (void)qyFunc_setCellDataWithModel:(YZEVoiceRoomInfoListModel *)qyParm_listModel {
    self.qyParm_listModel = qyParm_listModel;
    if (qyParm_listModel.type == YZEVoiceRoomInfoListOwner) {
        self.titleLabel.text = @"房主";
    } else if (qyParm_listModel.type == YZEVoiceRoomInfoListAdmin) {
        self.titleLabel.text = @"管理";
    } else if (qyParm_listModel.type == YZEVoiceRoomInfoListBlack) {
        self.titleLabel.text = @"拉黑";
    }
    
    
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:qyParm_listModel.qyParm_listArray];
    
    [self.qyParm_collctionView reloadData];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomInfoUserCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:qyParm_userReuseId forIndexPath:indexPath];
    
    
    YZEVoiceRoomInfoUserModel *qyParm_userModel = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:qyParm_userModel];
    
    return cell;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEVoiceRoomInfoUserModel *qyParm_userModel = self.dataSourceArray[indexPath.item];
    
    if (qyParm_userModel.is_add == YES) {
        
        if (self.qyParm_listModel.type == YZEVoiceRoomInfoListAdmin) {
            
            [QYCLA_MGJRouter openURL:qyParm_MCORoomInfoAddAdminRouter];
            
        } else if (self.qyParm_listModel.type == YZEVoiceRoomInfoListBlack) {
            
            [QYCLA_MGJRouter openURL:qyParm_MCORoomInfoAddBlackRouter];
        }
    } else {
        
        NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
        parameters[@"user_id"] = qyParm_userModel.user_id;



        
        [QYCLA_MGJRouter openURL:qyParm_MCORoomInfoViewUserRouter withUserInfo:[parameters copy] completion:nil];
        
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = kScaleWidth(17);
    CGFloat titleLabelY = PADDING;
    CGFloat titleLabelW = kScaleWidth(40);
    CGFloat titleLabelH = ITEM_HEIGHT;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat collctionViewX = kScaleWidth(58);
    CGFloat collctionViewY = titleLabelY;
    CGFloat collctionViewW = self.width - collctionViewX - kScaleWidth(17);
    CGFloat collctionViewH = self.height - PADDING * 2;
    self.qyParm_collctionView.frame = CGRectMake(collctionViewX, collctionViewY, collctionViewW, collctionViewH);
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
