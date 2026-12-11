
#define SEARCH_TEXTFIELD_HEIGHT  30

#import "QYCLA_SearchNavigationBar.h"

@interface QYCLA_SearchNavigationBar ()<UITextFieldDelegate>

@property (nonatomic, weak) UIButton *qyParm_cancelButton;
@property (nonatomic, copy) NSString *qyParm_placeHolder;
@end

@implementation QYCLA_SearchNavigationBar

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UITextField *qyParm_searchTF = [[UITextField alloc] init];
    qyParm_searchTF.clearButtonMode =  UITextFieldViewModeWhileEditing;
    qyParm_searchTF.layer.cornerRadius = SEARCH_TEXTFIELD_HEIGHT * 0.5;
    qyParm_searchTF.layer.masksToBounds = YES;
    qyParm_searchTF.textColor = kTitleColor222;
    qyParm_searchTF.delegate = self;
    qyParm_searchTF.font = kGlobelRegularFont(12);
    qyParm_searchTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_searchTF.returnKeyType = UIReturnKeySearch;
    qyParm_searchTF.backgroundColor = kWhiteColor;
    [qyParm_searchTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [self addSubview:qyParm_searchTF];
    self.qyParm_searchTF = qyParm_searchTF;
    
    UIView *leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(43), SEARCH_TEXTFIELD_HEIGHT)];
    qyParm_searchTF.leftView = leftView;
    
    
    CGFloat searchImageViewW = kScaleWidth(13);
    CGFloat searchImageViewH = kScaleWidth(13);
    CGFloat searchImageViewX = kScaleWidth(17);
    CGFloat searchImageViewY = (SEARCH_TEXTFIELD_HEIGHT - searchImageViewH) * 0.5;
    CGRect searchImageViewF = CGRectMake(searchImageViewX, searchImageViewY, searchImageViewW, searchImageViewH);
    UIImageView *searchImageView = [[UIImageView alloc] init];
    searchImageView.frame = searchImageViewF;
    searchImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("search_base_search")];

    [leftView addSubview:searchImageView];
    



    
    
    UIButton *qyParm_searchButton = [[UIButton alloc] init];
    [qyParm_searchButton setTitle:@"取消" forState:UIControlStateNormal];
    [qyParm_searchButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_searchButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_searchButton addTarget:self action:@selector(qyFunc_cancel) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_searchButton];
    self.qyParm_searchButton = qyParm_searchButton;
}

- (void)qyFunc_updatePlaceHolder:(NSString *)qyParm_placeHolder {
    
    self.qyParm_placeHolder = qyParm_placeHolder;
    self.qyParm_searchTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:qyParm_placeHolder];
    
}

- (void)qyFunc_search {
    if (self.qyParm_searchTF.text.isNotBlank) {
           [self.qyParm_searchTF resignFirstResponder];
           if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_searchBar:didClickToSearch:)]) {
               [self.delegate qyFunc_searchBar:self didClickToSearch:self.qyParm_searchTF.text];
           }
    } else {
       [Toast showTipsViewWithString:self.qyParm_placeHolder];
    }
}

- (void)qyFunc_cancel {
    
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController popViewControllerAnimated:YES];
    
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField {
    

    if (textField.text.isNotBlank) {
        [self.qyParm_searchTF resignFirstResponder];
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_searchBar:didClickToSearch:)]) {
            [self.delegate qyFunc_searchBar:self didClickToSearch:textField.text];
        }
    } else {
        [Toast showTipsViewWithString:self.qyParm_placeHolder];
    }
    return YES;
    
}


- (void)textFieldDidChange:(UITextField *)textField {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_searchBar:textDidChanged:)])
        [self.delegate qyFunc_searchBar:self textDidChanged:textField.text];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat searchButtonW = [self.qyParm_searchButton.titleLabel.text qyFunc_sizeWithFont:self.qyParm_searchButton.titleLabel.font].width + kScaleWidth(30);
    CGFloat searchButtonX = self.width - searchButtonW;
    CGFloat searchButtonH = SEARCH_TEXTFIELD_HEIGHT;
    CGFloat searchButtonY = (self.height - searchButtonH) * 0.5;
    self.qyParm_searchButton.frame = CGRectMake(searchButtonX, searchButtonY, searchButtonW, searchButtonH);
    
    CGFloat searchTFX = self.qyParm_cancelButton.right + kScaleWidth(10);
    CGFloat searchTFY = searchButtonY;
    CGFloat searchTFW = self.qyParm_searchButton.left - searchTFX;
    CGFloat searchTFH = searchButtonH;
    self.qyParm_searchTF.frame = CGRectMake(searchTFX, searchTFY, searchTFW, searchTFH);
    if (self.qyParm_isNaming) {
        self.qyParm_searchTF.frame = self.bounds;
    }
}
- (void)setQyParm_isNaming:(BOOL)qyParm_isNaming{
    _qyParm_isNaming = qyParm_isNaming;
    self.qyParm_searchButton.hidden = true;
    
}


@end
