<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/>
 <xsl:template name="tkhaiFooter-BCTC">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Người lập biểu</b><br/>(Ký, Ghi rõ họ tên) 
							
									<br/><xsl:value-of select="$tkchinh/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký, Ghi rõ họ tên) 
									
									<br/><xsl:value-of select="$tkchinh/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'yyyy')"/></i><br/>
									<b>Giám đốc </b><br/><i>(Ký, Ghi rõ họ tên, Đóng dấu) </i>
								
									<br/><xsl:value-of select="$tkchinh/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Quyết định số 15/2006/QĐ-BTC Ngày 20/03/2006 của Bộ Tài chính'"/>
	

<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT">	
	<xsl:variable name="pluc02" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT"/>	
	<div class="ndungtkhai_div">
	<div class="content">
    <div class="align-c"><b>LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP</b></div>	<br/>
    <div class="align-r"><i>Đơn vị tiền: đồng Việt Nam</i></div><br/>
    
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Chỉ tiêu </b></td>
            <td class="align-c"><b>Mã </b></td>
            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Số năm nay </b></td>
            <td class="align-c"><b>Số năm trước </b></td>
        </tr>
        <tr>
            <td class="align-c"><b>(1)</b></td>
            <td class="align-c"><b>(2) </b></td>
            <td class="align-c"><b>(3) </b></td>
            <td class="align-c"><b>(4) </b></td>
            <td class="align-c"><b>(5) </b></td>
            <td class="align-c"><b>(6)</b></td>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b>I</b></td>
            <td colspan="5"><b>I. Lưu chuyển tiền từ hoạt động sản xuất kinh doanh </b></td>
            </b>
        </tr>
        <tr>
            <td class="align-c">1</td>
            <td>1. Tiền thu từ bán hàng, cung cấp dịch vụ và doanh thu khác</td>
            <td class="align-c">01</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct01_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct01_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct01_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">2</td>
            <td>2. Tiền chi trả cho người cung cấp hàng hóa và dịch vụ</td>
            <td class="align-c">02</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct02_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct02_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct02_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">3</td>
            <td>3. Tiền chi trả cho người lao động</td>
            <td class="align-c">03</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct03_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct03_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct03_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">4</td>
            <td>4. Tiền chi trả lãi vay</td>
            <td class="align-c">04</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct04_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct04_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct04_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">5</td>
            <td>5. Tiền chi nộp thuế thu nhập doanh nghiệp</td>
            <td class="align-c">05</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct05_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct05_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct05_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">6</td>
            <td>6. Tiền thu khác từ hoạt động kinh doanh</td>
            <td class="align-c">06</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct06_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct06_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct06_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">7</td>
            <td>7. Tiền chi khác cho hoạt động kinh doanh</td>
            <td class="align-c">07</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct07_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct07_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct07_nNgoai"/></td>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b/></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động kinh doanh (20=01+02+...+06+07)</b> </td>
            <td class="align-c"><b>20</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct20_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct20_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct20_nNgoai"/></b></td>
            </b>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b>II</b></td>
            <td colspan="5"><b>II. Lưu chuyển tiền tệ từ hoạt động đầu tư </b></td>
            </b>
        </tr>
        <tr>
            <td class="align-c">1</td>
            <td>1. Tiền chi để mua sắm, xây dựng TSCĐ và các tài sản dài hạn khác</td>
            <td class="align-c">21</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct21_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct21_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct21_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">2</td>
            <td>2. Tiền thu từ thanh lý, nhượng bán TSCĐ, và tài sản dài hạn khác</td>
            <td class="align-c">22</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct22_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct22_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct22_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">3</td>
            <td>3. Tiền chi cho vay, mua các công cụ nợ của đơn vị khác</td>
            <td class="align-c">23</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct23_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct23_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct23_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">4</td>
            <td>4. Tiền thu hồi cho vay, bán lại công cụ nợ cho các đơn vị khác</td>
            <td class="align-c">24</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct24_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct24_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct24_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">5</td>
            <td>5. Tiền chi góp vốn đầu tư vào các đơn vị khác</td>
            <td class="align-c">25</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct25_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct25_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct25_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">6</td>
            <td>6. Tiền thu hồi đầu tư góp vốn vào công ty khác</td>
            <td class="align-c">26</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct26_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct26_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct26_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">7</td>
            <td>7. Tiền thu lãi cho vay, cổ tức và lợi nhuận được chia</td>
            <td class="align-c">27</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct27_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct27_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct27_nNgoai"/></td>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b/></td>
            <td><b>Lưu chuyển tiền thuần từ hoạt động đầu tư (30=21+22+...+26+27) </b></td>
            <td class="align-c"><b>30</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct30_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct30_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct30_nNgoai"/></b></td>
            </b>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b>III</b></td>
            <td colspan="5"><b>III. Lưu chuyển tiền từ hoạt động tài chính  </b></td>
            </b>
        </tr>
        <tr>
            <td class="align-c">1</td>
            <td>1. Tiền thu từ phát hành cổ phiếu, nhận vốn góp của chủ sở hữu</td>
            <td class="align-c">31</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct31_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct31_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct31_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">2</td>
            <td>2. Tiền chi trả vốn góp cho các chủ sở hữu, mua lại cổ phiếu của doanh nghiệp đã phát hành</td>
            <td class="align-c">32</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct32_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct32_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct32_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">3</td>
            <td>3. Tiền vay ngắn hạn, dài hạn nhận được</td>
            <td class="align-c">33</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct33_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct33_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct33_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">4</td>
            <td>4. Tiền chi trả nợ gốc vay</td>
            <td class="align-c">34</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct34_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct34_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct34_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">5</td>
            <td>5. Tiền chi trả nợ thuê tài chính</td>
            <td class="align-c">35</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct35_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct35_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct35_nNgoai"/></td>
        </tr>
        <tr>
            <td class="align-c">6</td>
            <td>6. Cổ tức, lợi nhuận đã trả cho chủ sở hữu</td>
            <td class="align-c">36</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct36_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct36_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct36_nNgoai"/></td>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b/></td>
            <td><b>Lưu chuyển thuần từ hoạt động tài chính (40=31+32+33+34+35+36) </b></td>
            <td class="align-c"><b>40</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct40_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct40_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct40_nNgoai"/></b></td></b>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b/></td>
            <td><b>Lưu chuyển tiền thuần trong kỳ (50=20+30+40) </b></td>
            <td class="align-c"><b>50</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct50_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct50_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct50_nNgoai"/></b></td>
            </b>
        </tr>
        <tr>
            <td class="align-c"><b/></td>
            <td><b>Tiền và tương đương tiền đầu kỳ</b></td>
            <td class="align-c"><b>60</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct60_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct60_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct60_nNgoai"/></b></td>
        </tr>
        <tr>
            <td class="align-c"/>
            <td>Ảnh hưởng của thay đổi tỷ giá hối đoái quy đổi ngoại tệ</td>
            <td class="align-c">61</td>
            <td class="align-l"><xsl:value-of select="$pluc02/ThuyetMinh/ct61_tMinh"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNay/ct61_nNay"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc02/SoNamNgoai/ct61_nNgoai"/></td>
        </tr>
        <tr>
            <b>
            <td class="align-c"><b/></td>
            <td><b>Tiền và tương đương tiền cuối kỳ (70=70+60+61) </b></td>
            <td class="align-c"><b>70</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc02/ThuyetMinh/ct70_tMinh"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNay/ct70_nNay"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc02/SoNamNgoai/ct70_nNgoai"/></b></td></b>
        </tr>

 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC">   
</xsl:call-template>
<br/><br/><br/>
<div class="ghichu"><b><i>Ghi chú (*): </i></b>Những chỉ tiêu không có số liệu có thể không phải trình bày nhưng không được đánh lại số thứ tự chỉ tiêu và “Mã số”.</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
	</xsl:template>		
</xsl:stylesheet>