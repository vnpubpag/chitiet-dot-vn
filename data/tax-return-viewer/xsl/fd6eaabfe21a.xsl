<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC41_LCTTTT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<table class="ttinnnt_table">
					<tr>
						<td class="align-c" rowSpan="2">
							<p>TÊN CƠ QUAN CẤP TRÊN: <xsl:value-of select="$tkchinh/tendonvicaptren"/></p>
							<p><b>ĐƠN VỊ BÁO CÁO: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/></b></p>
						</td>
						<tr>
							<td style="width:30%;text-align:center">
								<b>Mẫu số: B03-BCTC/XH-TT</b>
								<br/><i>(Ban hành kèm theo Thông tư số 41/2022/TT-BTC ngày 05 tháng 7 năm 2022 của Bộ trưởng Bộ Tài chính)</i>
							</td>
						</tr>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
								<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
							<br/>-------------------------
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							<br/>
							<b>BÁO CÁO LƯU CHUYỂN TIỀN TỆ</b>
						</td>
					</tr>
					<tr>
						<td class="align-c" colspan="2">
							Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
						</td>
					</tr>
					<br/>
				</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC41">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG/PHỤ TRÁCH KẾ TOÁN</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="33%">								
                                    <i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>THỦ TRƯỞNG ĐƠN VỊ</b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/PhanKy/thuTruongDonVi"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 41/2022/TT-BTC ngày 05 tháng 7 năm 2022 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL2" select="'(Theo phương pháp trực tiếp) (*)'"/>
	

<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCLCTT">	
	<xsl:variable name="pluc02" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCLCTT"/>	
	
		<xsl:call-template name="tkhaiHeader-plucBCTC41_LCTTTT">
		<xsl:with-param name="mauTKhai" select="'B03-BCTC/XH-TT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	 </xsl:call-template>
	 
	<div class="ndungtkhai_div">
	<div class="content">
	
	<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
			<td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Chỉ tiêu</b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Thuyết minh</b></td>
			<td class="align-c"><b>Năm nay</b></td>
            <td class="align-c"><b>Năm trước</b></td>
        </tr>
        <tr>
			<td class="align-c">A</td>
            <td class="align-c">B</td>
			<td class="align-c">C</td>
            <td class="align-c">D</td>
            <td class="align-c">1</td>
            <td class="align-c">2</td>
        </tr>
		<tr>
           <td class="align-c"><b>I</b></td>
		   <td><b>LƯU CHUYỂN TIỀN TỪ HOẠT ĐỘNG CHÍNH</b></td>
		   <td/>
		   <td/>	
		   <td/>
           <td/>
        </tr>
		<tr>
            <td class="align-c"><b>1</b></td>
			<td><b>Các khoản thu</b></td>
            <td class="align-c"><b>610</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct610"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct610)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct610)"/></b></td>
        </tr> 
		<tr>
            <td class="align-c">1.1</td>
			<td>- Tiền thu từ đóng góp tự nguyện của nhà tài trợ</td>
            <td class="align-c">611</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct611"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct611)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct611)"/></td>
        </tr> 
		<tr>
            <td class="align-c">1.2</td>
			<td>- Tiền thu từ hoạt động sản xuất, kinh doanh và cung cấp dịch vụ</td>
            <td class="align-c">612</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct612"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct612)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct612)"/></td>
        </tr> 
		<tr>
            <td class="align-c">1.3</td>
			<td>- Tiền thu từ NSNN cấp</td>
            <td class="align-c">613</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct613"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct613)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct613)"/></td>
        </tr> 
		<tr>
            <td class="align-c">1.4</td>
			<td>- Tiền thu khác</td>
            <td class="align-c">614</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct614"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct614)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct614)"/></td>
        </tr>
		
		<tr>
            <td class="align-c"><b>2</b></td>
			<td><b>Các khoản chi</b></td>
            <td class="align-c"><b>620</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct620"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct620)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct620)"/></b></td>
        </tr> 
		<tr>
            <td class="align-c">2.1</td>
			<td>Tiền chi cho hoạt động xã hội, từ thiện</td>
            <td class="align-c">621</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct621"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct621)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct621)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2.2</td>
			<td>Tiền chi quản lý bộ máy</td>
            <td class="align-c">622</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct622"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct622)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct622)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2.3</td>
			<td>Tiền chi sản xuất kinh doanh, dịch vụ</td>
            <td class="align-c">623</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct623"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct623)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct623)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2.4</td>
			<td>Tiền chi khác</td>
            <td class="align-c">624</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct624"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct624)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct624)"/></td>
        </tr>
		<tr>
            <td class="align-c"><b/></td>
			<td><b>Lưu chuyển tiền thuần từ hoạt động chính</b></td>
            <td class="align-c"><b>650</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct650"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct650)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct650)"/></b></td>
        </tr> 
		<tr>
           <td class="align-c"><b>II</b></td>
		   <td><b>LƯU CHUYỂN TIỀN TỪ HOẠT ĐỘNG ĐẦU TƯ</b></td>
		   <td/>
		   <td/>	
		   <td/>
           <td/>
        </tr>
		<tr>
            <td class="align-c">1</td>
			<td>Tiền thu từ thanh lý, nhượng bán tài sản cố định</td>
            <td class="align-c">651</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct651"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct651)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct651)"/></td>
        </tr>
		<tr>
            <td class="align-c">2</td>
			<td>Tiền thu từ các khoản đầu tư</td>
            <td class="align-c">652</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct652"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct652)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct652)"/></td>
        </tr>
		<tr>
            <td class="align-c">3</td>
			<td>Tiền chi XDCB, mua tài sản cố định</td>
            <td class="align-c">653</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct653"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct653)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct653)"/></td>
        </tr>
		<tr>
            <td class="align-c">4</td>
			<td>Lưu chuyển tiền thuần từ hoạt động đầu tư</td>
            <td class="align-c">660</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct660"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct660)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct660)"/></td>
        </tr>
		<tr>
            <td class="align-c"><b/></td>
			<td><b>Lưu chuyển tiền thuần từ hoạt động chính</b></td>
            <td class="align-c"><b>650</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct650"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct650)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct650)"/></b></td>
        </tr> 
		<tr>
           <td class="align-c"><b>III</b></td>
		   <td><b>LƯU CHUYỂN TIỀN TỪ HOẠT ĐỘNG TÀI CHÍNH</b></td>
		   <td/>
		   <td/>	
		   <td/>
           <td/>
        </tr>
		<tr>
            <td class="align-c">1</td>
			<td>Tiền thu từ các khoản đi vay</td>
            <td class="align-c">661</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct661"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct661)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct661)"/></td>
        </tr>
		<tr>
            <td class="align-c">2</td>
			<td>Tiền hoàn trả gốc vay</td>
            <td class="align-c">662</td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct662"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct662)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct662)"/></td>
        </tr>
		<tr>
            <td class="align-c"><b/></td>
			<td><b>Lưu chuyển tiền thuần từ hoạt động tài chính</b></td>
            <td class="align-c"><b>670</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct670"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct670)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct670)"/></b></td>
        </tr> 
		<tr>
            <td class="align-c"><b>IV</b></td>
			<td><b>Lưu chuyển tiền thuần trong kỳ</b></td>
            <td class="align-c"><b>680</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct680"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct680)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct680)"/></b></td>
        </tr>
		<tr>
            <td class="align-c"><b>V</b></td>
			<td><b>Số dư tiền và tương đương tiền đầu kỳ</b></td>
            <td class="align-c"><b>690</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct690"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct690)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct690)"/></b></td>
        </tr>
		<tr>
            <td class="align-c"><b>VI</b></td>
			<td><b>Ảnh hưởng của chênh lệch tỷ giá hối đoái</b></td>
            <td class="align-c"><b>695</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct695"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct695)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct695)"/></b></td>
        </tr>
		<tr>
            <td class="align-c"><b>VII</b></td>
			<td><b>Số dư tiền và tương đương tiền cuối kỳ</b></td>
            <td class="align-c"><b>700</b></td>
			<td class="align-c"><xsl:value-of select="$pluc02/ThuyetMinh/ct700"/></td>						
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamNay/ct700)"/></b></td>
            <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc02/NamTruoc/ct700)"/></b></td>
        </tr>

		
 </table>
 </div>	
 </div>
    <br/><br/>


<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC41">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>
</xsl:stylesheet>