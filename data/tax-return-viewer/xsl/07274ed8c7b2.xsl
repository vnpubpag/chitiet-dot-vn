<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC200">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<!-- mới -->
				<tr>
					<td class="align-c" colspan="3" style="width:80%">
						<b>PHỤ LỤC</b>
					</td>
					<td style="width:17% vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>(<i>
									<xsl:value-of select="$moTaBieuMau"/>
								</i>)
                    </div>
						</div>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="bketitle" colspan="3">
						<b>
							<xsl:value-of select="$tenPL1"/>
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="3">
						<i>
							<xsl:value-of select="$ghiChuPL"/>
						</i>
					</td>
				</tr>
				<!-- end -->
				<tr>
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[02] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l">
						<b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC200-GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>Người lập biểu</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>Kế toán trưởng </b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLap,'yyyy')"/></i><br/>
									<b>Giám đốc </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 200/2014/TT-BTC Ngày 22/12/2014 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="'(Theo phương pháp trực tiếp) (*)'"/>
		
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT">	
	<xsl:variable name="pluc03" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_LCTTTT"/>	
	
		<xsl:call-template name="tkhaiHeader-plucBCTC200">
		<xsl:with-param name="mauTKhai" select="'B 03a – DN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO LƯU CHUYỂN TIỀN TỆ GIỮA NIÊN ĐỘ HỢP NHẤT (Theo phương pháp gián tiếp)'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
	  
	<div class="ndungtkhai_div">
	<div class="content">
<!--    <div class="align-c"><b>BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH </b></div>	<br/>
    <div class="align-c"><b><xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/></b></div>	<br/> -->

    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Chỉ tiêu </b></td>
            <td class="align-c" rowspan="2"><b>Mã số</b></td>
            <td class="align-c" rowspan="2"><b>Thuyết minh </b></td>
            <td class="align-c" colspan="2"><b>Lũy kế từ đầu năm đến cuối quý này </b></td>
        </tr>
       <tr>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
        </tr> 
        <tr>
            <td class="align-c">1</td>
            <td class="align-c">2</td>
            <td class="align-c">3</td>
            <td class="align-c">4 </td>
            <td class="align-c">5 </td>
        </tr>
        <tr>
            <td><b>I. Lưu chuyển tiền từ hoạt động kinh doanh </b></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="number align-r"><b/></td>
            <td class="number align-r"><b/></td>
        </tr>
          <tr>
            <td>1. Tiền thu từ bán hàng, cung cấp dịch vụ và doanh thu khác</td>
            <td class="align-c">01</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct01"/></td>
        </tr>
          <tr>
            <td>2. Tiền chi trả cho người cung cấp hàng hóa và dịch vụ</td>
            <td class="align-c">02</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct02"/></td>
        </tr>
           <tr>
            <td>3. Tiền chi trả cho người lao động</td>
            <td class="align-c">03</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct03"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct03"/></td>
        </tr>
           <tr>
            <td>4. Tiền lãi vay đã trả</td>
            <td class="align-c">04</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct04"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct04"/></td>
        </tr>
            <tr>
            <td>5. Thuế thu nhập doanh nghiệp đã nộp</td>
            <td class="align-c">05</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct05"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct05"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct05"/></td>
        </tr>
            <tr>
            <td>6. Tiền thu khác từ hoạt động kinh doanh</td>
            <td class="align-c">06</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct06"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct06"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct06"/></td>
        </tr>
            <tr>
            <td>7. Tiền chi khác cho hoạt động kinh doanh </td>
            <td class="align-c">07</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct07"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct07"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct07"/></td>
        </tr>
            <tr>
            <td><b>Lưu chuyển tiền thuần từ hoạt động kinh doanh (20 = 01 + 02 + 03 + 04 + 05 + 06 + 07)</b></td>
            <td class="align-c"><b>20</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamNay/ct20"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct20"/></b></td>
        </tr>
            <tr>
            <td><b>II. Lưu chuyển tiền từ hoạt động đầu tư</b></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="number align-r"><b/></td>
            <td class="number align-r"><b/></td>
        </tr>
           <tr>
            <td>1.Tiền chi để mua sắm, xây dựng TSCĐ và các tài sản dài hạn khác</td>
            <td class="align-c">21</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct21"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct21"/></td>
        </tr>
           <tr>
            <td>2.Tiền thu từ thanh lý, nhượng bán TSCĐ và các tài sản dài hạn khác</td>
            <td class="align-c">22</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct22"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct22"/></td>
        </tr>
            <tr>
            <td>3.Tiền chi cho vay, mua các công cụ nợ của đơn vị khác</td>
            <td class="align-c">23</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct23"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct23"/></td>
        </tr>
           <tr>
            <td>4.Tiền thu hồi cho vay, bán lại các công cụ nợ của đơn vị khác</td>
            <td class="align-c">24</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct24"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct24"/></td>
        </tr>
           <tr>
            <td>5.Tiền chi đầu tư góp vốn vào đơn vị khác</td>
            <td class="align-c">25</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct25"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct25"/></td>
        </tr>
          <tr>
            <td>6.Tiền thu hồi đầu tư góp vốn vào đơn vị khác</td>
            <td class="align-c">26</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct26"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct26"/></td>
        </tr>
           <tr>
            <td>7.Tiền thu lãi cho vay, cổ tức và lợi nhuận được chia</td>
            <td class="align-c">27</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct27"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct27"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct27"/></td>
        </tr>
         <tr>
            <td><b>Lưu chuyển tiền thuần từ hoạt động đầu tư (30 = 21 + 22 + 23 + 24 + 25 + 26 + 27)</b></td>
            <td class="align-c"><b>30</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamNay/ct30"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct30"/></b></td>
        </tr>
         <tr>
            <td><b>III. Lưu chuyển tiền từ hoạt động tài chính</b></td>
            <td class="align-c"><b/></td>
            <td class="align-c"><b/></td>
            <td class="number align-r"><b/></td>
            <td class="number align-r"><b/></td>
        </tr>
        <tr>
            <td>1. Tiền thu từ phát hành cổ phiếu, nhận vốn góp của chủ sở hữu</td>
            <td class="align-c">31</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct31"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct31"/></td>
        </tr>
        <tr>
            <td>2. Tiền trả lại vốn góp cho các chủ sở hữu, mua lại cổ phiếu  của doanh nghiệp đã phát hành   </td>
            <td class="align-c">32</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct32"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct32"/></td>
        </tr>
      <tr>
            <td>3. Tiền thu từ đi vay</td>
            <td class="align-c">33</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct33"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct33"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct33"/></td>
        </tr>   
        <tr>
            <td>4. Tiền trả nợ gốc vay</td>
            <td class="align-c">34</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct34"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct34"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct34"/></td>
        </tr> 
       <tr>
            <td>5. Tiền trả nợ gốc thuê tài chính</td>
            <td class="align-c">35</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct35"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct35"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct35"/></td>
        </tr> 
          <tr>
            <td>6. Cổ tức, lợi nhuận đã trả cho chủ sở hữu</td>
            <td class="align-c">36</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct36"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct36"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct36"/></td>
        </tr> 
       <tr>
            <td><i><b>Lưu chuyển tiền thuần từ hoạt động tài chính (40 = 31 + 32 + 33 + 34 + 35 + 36)</b></i></td>
            <td class="align-c"><b>40</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamNay/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct40"/></b></td>
        </tr>
           <tr>
            <td><b>Lưu chuyển tiền thuần trong kỳ (50 = 20+30+40)</b></td>
            <td class="align-c"><b>50</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamNay/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct50"/></b></td>
        </tr>
           <tr>
            <td>Tiền và tương đương tiền đầu kỳ</td>
            <td class="align-c">60</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct60"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct60"/></td>
        </tr>
           <tr>
            <td>Ảnh hưởng của thay đổi tỷ giá hối đoái quy đổi ngoại tệ</td>
            <td class="align-c">61</td>
            <td class="align-l"><xsl:value-of select="$pluc03/ThuyetMinh/ct61"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamNay/ct61"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct61"/></td>
        </tr> 
         <tr>
            <td><b>Tiền và tương đương tiền cuối kỳ (70 = 50+60+61)</b></td>
            <td class="align-c"><b>70</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc03/ThuyetMinh/ct70"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamNay/ct70"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc03/LuyKeNamTruoc/ct70"/></b></td>
        </tr>
        
 </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC200-GND">   
</xsl:call-template>
<br/>
<div><b>Số chứng chỉ hành nghề: <xsl:value-of select="$tkchinh/soChungChiHanhNghe"/></b></div><br/>
<div><b>Đơn vị cung cấp dịch vụ kế toán: <xsl:value-of select="$tkchinh/donViCCapDVuKToan"/></b></div><br/>		<br/>
		
<div><b><i>Ghi chú: </i></b> <br/>Đối với người lập biểu là các đơn vị dịch vụ kế toán phải ghi rõ Số chứng chỉ hành nghề, tên và địa chỉ Đơn vị cung cấp dịch vụ kế toán. Người lập biểu là cá nhân ghi rõ Số chứng chỉ hành nghề.<br/>
(*) Nội dung các chỉ tiêu và mã số của báo cáo này như các chỉ tiêu của Báo cáo lưu chuyển tiền tệ năm - Mẫu B03 –DN<br/>
</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>		
</xsl:stylesheet>