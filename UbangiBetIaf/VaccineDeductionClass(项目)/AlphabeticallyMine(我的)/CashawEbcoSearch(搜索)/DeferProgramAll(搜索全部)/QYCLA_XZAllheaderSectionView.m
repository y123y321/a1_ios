
#import "QYCLA_XZAllheaderSectionView.h"
#import "QYCLA_SPButton.h"

@interface QYCLA_XZAllheaderSectionView()

@property (strong, nonatomic) UILabel *qyParm_leftLabel;

@property (strong, nonatomic) UIView *qyParm_lineView;

@property (strong, nonatomic) QYCLA_SPButton *qyParm_moreBtn;

@end

@implementation QYCLA_XZAllheaderSectionView

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithReuseIdentifier:reuseIdentifier]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.contentView.backgroundColor = [UIColor whiteColor];
    
    self.qyParm_leftLabel = [[UILabel alloc] init];
    self.qyParm_leftLabel.textColor = kColor(0x2b273a);
    self.qyParm_leftLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_leftLabel];
    
    self.qyParm_lineView = [[UIView alloc] init];
    self.qyParm_lineView.backgroundColor = kColor(0xf4f5fa);
    [self.contentView addSubview:self.qyParm_lineView];
    
    self.qyParm_moreBtn = [[QYCLA_SPButton alloc] init];
    [self.qyParm_moreBtn setTitle:@"更多 " forState:(UIControlStateNormal)];
    [self.qyParm_moreBtn setImage:[UIImage imageNamed:kHMD("app_right")] forState:(UIControlStateNormal)];

    [self.qyParm_moreBtn setTitleColor:kColor(0x2b273a) forState:(UIControlStateNormal)];
    self.qyParm_moreBtn.titleLabel.font = kGlobelRegularFont(12);
    self.qyParm_moreBtn.imagePosition = SPButtonImagePositionRight;
    [self.contentView addSubview:self.qyParm_moreBtn];
    [self.qyParm_moreBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        if (_qyParm_callBack) {
            _qyParm_callBack(sender);
        }
    }];
    
    
    [self.qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.contentView);
        make.height.offset(8);
    }];
    
    [self.qyParm_leftLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView).multipliedBy(1.1);
        make.left.offset(16);
    }];
    
    [self.qyParm_moreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_leftLabel);
        make.right.offset(-16);
    }];
}

- (void)setLeftString:(NSString *)leftString showLine:(BOOL)showLine moreAction:(void(^)(id action))moreAction {
    self.qyParm_leftLabel.text = leftString;
    self.qyParm_lineView.hidden = showLine;
    self.qyParm_callBack = ^(id  _Nonnull sender) {
        moreAction(sender);
    };
}

@end
