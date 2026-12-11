
#import "QYCLA_VoiceWordView.h"
#import "QYCLA_VoiceWordModel.h"
@interface QYCLA_VoiceWordView ()
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_wordLabel;
@property (nonatomic, weak) UIButton *qyParm_changeButton;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSMutableArray *showedArray;
@end

@implementation QYCLA_VoiceWordView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
        [self qyFunc_getData];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"请录制一段6~30秒的语音";
    titleLabel.textColor = kThemeColor;
    titleLabel.font = kGlobelRegularFont(12);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *qyParm_wordLabel = [[UILabel alloc] init];
    qyParm_wordLabel.numberOfLines = 0;
    qyParm_wordLabel.textColor = kTitleColor666;
    qyParm_wordLabel.font = kGlobelRegularFont(14);
    [self addSubview:qyParm_wordLabel];
    self.qyParm_wordLabel = qyParm_wordLabel;
    
    UIButton *qyParm_changeButton = [[UIButton alloc] init];
    qyParm_changeButton.hidden = YES;
    [qyParm_changeButton setTitle:@"换一组" forState:UIControlStateNormal];
    [qyParm_changeButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    qyParm_changeButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_changeButton addTarget:self action:@selector(qyFunc_touchExchange) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_changeButton];
    self.qyParm_changeButton = qyParm_changeButton;
}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:qyParm_MCOEditVoiceWord pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        
        NSArray *list = [data valueForKey:@"list"];



        
        for (NSDictionary *dic in list) {
            
            QYCLA_VoiceWordModel *model = [QYCLA_VoiceWordModel qyFunc_modelWithJson:dic];
            
            [self.dataSourceArray addObject:model];
            
        }
        
        if (self.dataSourceArray.count > 0) {
            self.qyParm_changeButton.hidden = NO;
            [self qyFunc_touchExchange];
        }

        

        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:NO];
}


- (void)qyFunc_touchExchange {
    
    NSInteger count = self.dataSourceArray.count;
    
    if (count <= 0) {
        
        [self.dataSourceArray addObjectsFromArray:self.showedArray];
        [self.showedArray removeAllObjects];
        
        count = self.dataSourceArray.count;
    }
    
    if (count > 0) {
        NSInteger r = arc4random_uniform((int)count);
        
        QYCLA_VoiceWordModel *rModel = self.dataSourceArray[r];
        
        self.qyParm_wordLabel.text = rModel.voice_word_value;
        
        [self.showedArray addObject:rModel];
        
        [self.dataSourceArray removeObject:rModel];
        
        [self setNeedsLayout];
        [self layoutIfNeeded];
    }
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = kScaleWidth(40);
    CGFloat titleLabelW = self.width;
    CGFloat titleLabelH = kScaleWidth(13);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    

    CGSize wordSize = [self.qyParm_wordLabel.text qyFunc_sizeWithFont:self.qyParm_wordLabel.font maxW:kScaleWidth(284)];
    
    
    CGFloat wordLabelW = wordSize.width;
    CGFloat wordLabelH = kScaleWidth(113);
    CGFloat wordLabelX = (self.width - wordLabelW) * 0.5;
    CGFloat wordLabelY = self.titleLabel.bottom;
    self.qyParm_wordLabel.frame = CGRectMake(wordLabelX, wordLabelY, wordLabelW, wordLabelH);
    
    
    CGFloat changeButtonW = kScaleWidth(68);
    CGFloat changeButtonH = kScaleWidth(25);
    CGFloat changeButtonX = (self.width - changeButtonW) * 0.5;
    CGFloat changeButtonY = self.qyParm_wordLabel.bottom;
    self.qyParm_changeButton.frame = CGRectMake(changeButtonX, changeButtonY, changeButtonW, changeButtonH);
    [self.qyParm_changeButton qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectSameCornerRadiusMake(changeButtonH * 0.5);
        rectCorner.fillColor = kColor(0xffffff);
        rectCorner.borderColor = kColor(0xCCCCCC);
        rectCorner.borderWidth = 1;
    }];
    
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)showedArray {
    
    if (!_showedArray) {
        _showedArray = [NSMutableArray array];
    }
    return _showedArray;
}

@end
