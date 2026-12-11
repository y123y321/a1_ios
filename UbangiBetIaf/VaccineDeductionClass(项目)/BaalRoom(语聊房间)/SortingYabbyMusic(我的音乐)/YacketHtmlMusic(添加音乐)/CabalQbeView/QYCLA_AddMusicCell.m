
#import "QYCLA_AddMusicCell.h"

@interface QYCLA_AddMusicCell ()
@property (nonatomic, weak) UIImageView *qyParm_musicImageView;
@property (nonatomic, weak) UILabel *qyParm_musicNameLabel;
@property (nonatomic, weak) UIButton *addButton;
@property (nonatomic, strong) QYCLA_AddMusicModel *model;
@end

static NSString * const reuseId = @"QYCLA_AddMusicCell";
@implementation QYCLA_AddMusicCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_AddMusicCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_AddMusicCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        
        [self qyFunc_setUpCell];
    }
    return self;
    
}

- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_musicImageView = [[UIImageView alloc] init];
    qyParm_musicImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_music_music")];

    [self.contentView addSubview:qyParm_musicImageView];
    self.qyParm_musicImageView = qyParm_musicImageView;
    
    UILabel *qyParm_musicNameLabel = [[UILabel alloc] init];
    qyParm_musicNameLabel.textColor = kTitleColor222;
    qyParm_musicNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_musicNameLabel];
    self.qyParm_musicNameLabel = qyParm_musicNameLabel;
    
    UIButton *addButton = [[UIButton alloc] init];
    [addButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    [addButton setTitle:@"添加" forState:UIControlStateNormal];
    [addButton setTitle:@"已添加" forState:UIControlStateSelected];
    addButton.titleLabel.font = kGlobelRegularFont(12);
    [addButton addTarget:self action:@selector(qyFunc_addMusic) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:addButton];
    self.addButton = addButton;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_AddMusicModel *)model {
    self.model = model;
    self.qyParm_musicNameLabel.text = model.musicName;
    
    self.addButton.selected = model.isAdd;
    if (model.isAdd == YES) {
        self.addButton.backgroundColor = kColor(0xDDDDDD);
    } else {
        self.addButton.backgroundColor = kThemeColor;
    }
    
}

- (void)qyFunc_addMusic {
    
    
    if (self.qyParm_addMusicHandler) {
        self.qyParm_addMusicHandler();
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat musicImageViewW = kScaleWidth(16);
    CGFloat musicImageViewH = kScaleWidth(16);
    CGFloat musicImageViewX = kMargin16;
    CGFloat musicImageViewY = (self.height - musicImageViewH) * 0.5;
    self.qyParm_musicImageView.frame = CGRectMake(musicImageViewX, musicImageViewY, musicImageViewW, musicImageViewH);
    
    CGFloat addButtonW = kScaleWidth(68);
    CGFloat addButtonH = kScaleWidth(25);
    CGFloat addButtonX = self.width - musicImageViewX - addButtonW;
    CGFloat addButtonY = (self.height - addButtonH) * 0.5;
    self.addButton.frame = CGRectMake(addButtonX, addButtonY, addButtonW, addButtonH);
    [self.addButton qyFunc_cornerAllCornersWithCornerRadius:addButtonH * 0.5];
    
    CGFloat musicNameLabelX = self.qyParm_musicImageView.right + kScaleWidth(11);
    CGFloat musicNameLabelY = 0;
    CGFloat musicNameLabelW = addButtonX - musicNameLabelX;
    CGFloat musicNameLabelH = self.height - musicNameLabelY * 0.5;
    self.qyParm_musicNameLabel.frame = CGRectMake(musicNameLabelX, musicNameLabelY, musicNameLabelW, musicNameLabelH);
    
}

@end
