//
//  DetailCalculatorController.m
//  MacroEcon
//
//  Created by Michael Spade on 4/16/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import "DetailCalculatorController.h"
#import "CustomBackground.h"
#import <GoogleMobileAds/GoogleMobileAds.h>

@interface DetailCalculatorController ()<GADBannerViewDelegate,GADInterstitialDelegate>

@property (strong,nonatomic) IBOutlet UITableViewCell *cell1;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell2;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell3;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell4;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell5;
@property (strong,nonatomic) IBOutlet UITableViewCell *cell6;

@property (strong, nonatomic) IBOutlet UILabel *textL1;
@property (strong, nonatomic) IBOutlet UILabel *textL2;
@property (strong, nonatomic) IBOutlet UILabel *textL3;
@property (strong, nonatomic) IBOutlet UILabel *textL4;
@property (strong, nonatomic) IBOutlet UILabel *textL5;
@property (strong, nonatomic) IBOutlet UILabel *textLTotal;
@property(nonatomic, weak) IBOutlet DFPBannerView *bannerView;
@property(nonatomic, strong) DFPInterstitial *interstitial;

@end

@implementation DetailCalculatorController

@synthesize text1,text2,text3,text4,text5,totalText;

- (void)viewDidLoad

{
    [super viewDidLoad];
    
    self.tableView.backgroundView = [[CustomBackground alloc] init];
    
    self.cell1.layer.cornerRadius = 2;
    self.cell1.layer.masksToBounds = NO;
    self.cell1.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell1.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell1.layer.shadowOpacity = 0.2;
    self.cell1.layer.shadowRadius = 5;
    
    self.cell2.layer.cornerRadius = 2;
    self.cell2.layer.masksToBounds = NO;
    self.cell2.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell2.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell2.layer.shadowOpacity = 0.2;
    self.cell2.layer.shadowRadius = 5;

    self.cell3.layer.cornerRadius = 2;
    self.cell3.layer.masksToBounds = NO;
    self.cell3.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell3.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell3.layer.shadowOpacity = 0.2;
    self.cell3.layer.shadowRadius = 5;

    self.cell4.layer.cornerRadius = 2;
    self.cell4.layer.masksToBounds = NO;
    self.cell4.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell4.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell4.layer.shadowOpacity = 0.2;
    self.cell4.layer.shadowRadius = 5;

    self.cell5.layer.cornerRadius = 2;
    self.cell5.layer.masksToBounds = NO;
    self.cell5.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell5.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell5.layer.shadowOpacity = 0.2;
    self.cell5.layer.shadowRadius = 5;

    self.cell6.layer.cornerRadius = 2;
    self.cell6.layer.masksToBounds = NO;
    self.cell6.layer.shadowOffset = CGSizeMake(1, 2);
    self.cell6.layer.shadowColor = [UIColor blackColor].CGColor;
    self.cell6.layer.shadowOpacity = 0.2;
    self.cell6.layer.shadowRadius = 5;
    
    if (@available(iOS 13.0, *)) {
        self.cell1.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell2.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell3.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell4.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell5.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
        self.cell6.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }

    if ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPhone)
    {
        
        text1.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text2.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text3.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text4.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        text5.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        totalText.keyboardType = UIKeyboardTypeNumbersAndPunctuation;
        
        text1.delegate = self;
        text2.delegate = self;
        text3.delegate = self;
        text4.delegate = self;
        text5.delegate = self;
        totalText.delegate = self;
    }
    self.navigationItem.title = self.formulaNameString;
    self.textL1.text = self.cell1String;
    self.textL2.text = self.cell2String;
    self.textL3.text = self.cell3String;
    self.textL4.text = self.cell4String;
    self.textL5.text = self.cell5String;
    self.textLTotal.text = self.totalCellString;
    
    if ([self.rowString hasPrefix:@"1"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"2"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"3"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"4"])
    {
        
    }
    else if ([self.rowString hasPrefix:@"5"])
    {
        
    }
    else if ([self.rowString hasPrefix:@"6"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"7"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"8"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"9"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"10"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"11"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"12"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"13"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"14"])
    {
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"15"])
    {
        self.cell2.hidden = YES;
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"16"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"17"])
    {
        self.cell3.hidden = YES;
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }
    else if ([self.rowString hasPrefix:@"18"])
    {
        self.cell4.hidden = YES;
        self.cell5.hidden = YES;
    }

   self.bannerView.adUnitID = @"ca-app-pub-2206256185891076/4221049342";
   self.bannerView.rootViewController = self;
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
    GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
   [self.bannerView loadRequest:[DFPRequest request]];
   self.bannerView.delegate = self;
    self.interstitial = [self createAndLoadInterstitial];
    }

    - (DFPInterstitial *)createAndLoadInterstitial {
        DFPInterstitial *interstitial = [[DFPInterstitial alloc] initWithAdUnitID:@"ca-app-pub-2206256185891076/1677584268"];
        interstitial.delegate = self;
        
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"2bd33bdbd700f089bdb3634aa1bed0f1" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"392ec377febe7bf0eaced69593a2fa3f" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"e0eaa99e9de9a10591e282378033144a" ];
        GADMobileAds.sharedInstance.requestConfiguration.testDeviceIdentifiers = @[ @"d35fa22c9e65b89dbf57479aedde16ab" ];
        [interstitial loadRequest:[DFPRequest request]];
        return interstitial;
    }

    - (void)interstitialDidDismissScreen:(DFPInterstitial *)interstitial {
        self.interstitial = [self createAndLoadInterstitial];
        [self cancelButton];
    }

-(void)viewWillAppear:(BOOL)animated
{
    if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MacroEcon.RemoveAds"])
    {
        self.bannerView.hidden = YES;
    }
    else
    {
        self.bannerView.hidden = NO;
    }
}

-(void)viewWillDisappear:(BOOL)animated
{
    self.bannerView.hidden = YES;
}


- (void)adViewDidReceiveAd:(GADBannerView *)bannerView
{
    self.bannerView.hidden = NO;
}

- (void)adView:(GADBannerView *)adView didFailToReceiveAdWithError:(GADRequestError *)error
{
    NSLog(@"adView:didFailToReceiveAdWithError: %@", error.localizedDescription);
    self.bannerView.hidden = YES;
}

-(void)viewDidAppear:(BOOL)animated
{
    [self calculate];
}

- (BOOL)textFieldShouldReturn:(UITextField *)theTextField
{
	
	if (theTextField == theTextField)
    {
        [self calculate];
		[theTextField resignFirstResponder];
	}
    return NO;
	
}


- (void)didReceiveMemoryWarning
{
    [super didReceiveMemoryWarning];
}

- (void)calculate
{
    
    if ([self.rowString hasPrefix:@"1"])
    {
        [self aTRCalculate];
    }
    else if ([self.rowString hasPrefix:@"2"])
    {
        [self cPICalculate];
    }
    else if ([self.rowString hasPrefix:@"3"])
    {
        [self cedCalculate];
    }
    else if ([self.rowString hasPrefix:@"4"])
    {
        [self gDPCalculate];
    }
    else if ([self.rowString hasPrefix:@"5"])
    {
        [self gDPICalculate];
    }
    else if ([self.rowString hasPrefix:@"6"])
    {
        [self gDPFCalculate];
    }
    else if ([self.rowString hasPrefix:@"7"])
    {
        [self iedCalculate];
    }
    else if ([self.rowString hasPrefix:@"8"])
    {
        [self iRCalculate];
    }
    else if ([self.rowString hasPrefix:@"9"])
    {
        [self lFPRCalculate];
    }
    else if ([self.rowString hasPrefix:@"10"])
    {
        [self mTRCalculate];
    }
    else if ([self.rowString hasPrefix:@"11"])
    {
        [self pCCalculate];
    }
    else if ([self.rowString hasPrefix:@"12"])
    {
        [self pedCalculate];
    }
    else if ([self.rowString hasPrefix:@"13"])
    {
        [self pesCalculate];
    }
    else if ([self.rowString hasPrefix:@"14"])
    {
        [self rerCalculate];
    }
    else if ([self.rowString hasPrefix:@"15"])
    {
        [self rCalculate];
    }
    else if ([self.rowString hasPrefix:@"16"])
    {
        [self cyCalculate];
    }
    else if ([self.rowString hasPrefix:@"17"])
    {
        [self uRCalculate];
    }
    else if ([self.rowString hasPrefix:@"18"])
    {
        [self vomCalculate];
    }

}

- (void)gDPCalculate
{
    float nXValue = [text4.text floatValue] - [text4.text floatValue];
    float totalValue = [text1.text floatValue] + [text2.text floatValue] + [text3.text floatValue] + nXValue;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)gDPICalculate
{
    float totalValue = [text1.text floatValue] + [text2.text floatValue] + [text3.text floatValue] +[text4.text floatValue] + [text5.text floatValue] ;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)gDPFCalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)uRCalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)pCCalculate
{
    float preValue1 = [text1.text floatValue] - [text2.text floatValue];
    float preValue2 = preValue1 / [text2.text floatValue];
    float totalValue = preValue2 * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)lFPRCalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)cPICalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)iRCalculate
{
    float preValue1 = [text1.text floatValue] - [text2.text floatValue];
    float preValue2 = preValue1 / [text2.text floatValue];
    float totalValue = preValue2 * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)rCalculate
{
    float totalValue = 70 / [text1.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)aTRCalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)mTRCalculate
{
    float preValue = [text1.text floatValue] / [text2.text floatValue];
    float totalValue = preValue * 100;
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)rerCalculate
{
    float preValue = [text1.text floatValue] * [text2.text floatValue];
    float totalValue = preValue / [text3.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)vomCalculate
{
    float preValue = [text1.text floatValue] * [text2.text floatValue];
    float totalValue = preValue / [text3.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)cyCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)pedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)iedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)cedCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}

- (void)pesCalculate
{
    float totalValue = [text1.text floatValue] / [text2.text floatValue];
    totalText.text = [NSString stringWithFormat:@"%.4f",totalValue];
}


-(IBAction)cancel:(id)sender
{
    NSUserDefaults *prefs = [NSUserDefaults standardUserDefaults];
    NSString *adLoadCount = [prefs stringForKey:@"adLoadCount"];
    int cancelCount = [adLoadCount intValue];
    cancelCount = cancelCount + 1;
    adLoadCount = [NSString stringWithFormat:@"%d",cancelCount];
    [prefs setObject:adLoadCount forKey:@"adLoadCount"];

    if ([adLoadCount hasSuffix:@"4"] || [adLoadCount hasSuffix:@"9"]){
        if (self.interstitial.isReady){
            if([[NSUserDefaults standardUserDefaults] boolForKey:@"SpadeApps.MacroEcon.RemoveAds"]){
                [self cancelButton];
            }
            else{
                [self.interstitial presentFromRootViewController:self];
            }
        }
        else{
            [self cancelButton];
        }
    }
    else{
        [self cancelButton];
    }
}

-(void)cancelButton
{
    [self.navigationController popViewControllerAnimated:YES];
}

- (IBAction)addText:(id)sender
{
    [self calculate];
}



@end
