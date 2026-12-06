<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC71_KQHDSXKD">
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
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:50%;text-align:center">
				<b>Mẫu số B02 - HTX</b>

<br/><i>(Kèm theo Thông tư số 71/2024/TT-BTC ngày 07 tháng 10 năm 2024 của Bộ trưởng Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						BÁO CÁO KẾT QUẢ HOẠT ĐỘNG
						 </b>
						
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
				
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC71">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành theo Thông tư số 125/2011/TT-BTC ngày 05/09/2011 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="''"/>
				<xsl:call-template name="tkhaiHeader-plucBCTC71_KQHDSXKD">
		<xsl:with-param name="mauTKhai" select="'B02 – CTQ'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BÁO CÁO KẾT QUẢ HOẠT ĐỘNG KINH DOANH'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL1"/>
	  </xsl:call-template>
		
<!-- KẾT QUẢ HOẠT ĐỘNG SẢN XUẤT KINH DOANH  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCKQHD">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCKQHD"/>	
  
	<div class="ndungtkhai_div">
	<div class="content">

<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>Chỉ tiêu </b></td>
            <td class="align-c"><b>Mã số</b></td>
            <td class="align-c"><b>Thuyết minh </b></td>
            <td class="align-c"><b>Năm nay </b></td>
            <td class="align-c"><b>Năm trước </b></td>
        </tr>
        <tr>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2</b></td>
            <td class="align-c"><b>3</b></td>
            <td class="align-c"><b>4 </b></td>
            <td class="align-c"><b>5</b></td>
        </tr>
       
        <tr>
            <td><b>1. Doanh thu hoạt động sản xuất kinh doanh </b></td>
            <td class="align-c"><b>01</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct01"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct01"/></td>
        </tr>
        <tr>
            <b>
            <td><b>- Doanh thu của giao dịch bên ngoài</b></td>
            <td class="align-c"><b>01a</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct01a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct01a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct01a"/></b></td>
            </b>
        </tr>
		<tr>
            <td><b>- Doanh thu của giao dịch nội bộ</b></td>
            <td class="align-c"><b>01b</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct01b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct01b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct01b"/></td>
        </tr>
                <tr>
            <td><b>2. Các khoản giảm trừ doanh thu</b></td>
            <td class="align-c"><b>02</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct02"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct02"/></td>
        </tr>
        
        <tr>
            <td><b>- Giảm trừ doanh thu của giao dịch bên ngoài</b></td>
            <td class="align-c"><b>02a</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct02a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct02a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct02a"/></b></td>
            
        </tr>
       <tr>
            <td><b>- Giảm trừ doanh thu của giao dịch nội bộ</b></td>
            <td class="align-c"><b>02b</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct02b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct02b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct02b"/></td>
        </tr>
       <tr>
            <td><b>3. Doanh thu thuần hoạt động sản xuất kinh doanh (10 = 01-02)</b></td>
            <td class="align-c"><b>10</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct10"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct10"/></td>
        </tr>
         <tr>
            <td><b>- Doanh thu thuần của giao dịch bên ngoài</b></td>
            <td class="align-c"><b>10a</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct10a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct10a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct10a"/></td>
        </tr>
        <tr>
            <td><b>- Doanh thu thuần của giao dịch nội bộ</b></td>
            <td class="align-c"><b>10b</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct10b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct10b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct10b"/></td>
        </tr>
		<tr>
            <td><b>4. Giá vốn hàng bán</b></td>
            <td class="align-c"><b>11</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct11"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct11"/></td>
        </tr>
        <tr>
            <td><b>- Giá vốn hàng bán của giao dịch bên ngoài</b></td>
            <td class="align-c"><b>11a</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct11a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct11a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct11a"/></td>
        </tr>
        <tr>
            <td><b>- Chi phí của giao dịch nội bộ</b></td>
            <td class="align-c"><b>11b</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct11b"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct11b"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct11b"/></b></td>
        </tr>
      <tr>
            <td><b>5. Chi phí quản lý kinh doanh</b></td>
            <td class="align-c"><b>12</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct12"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct12"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct12"/></b></td>
        </tr>
		<tr>
            <td><b>Trong đó</b></td>
            <td/>
            <td/>
			<td/>
			<td/>
        </tr>
        <tr>
            <td><b>- Chi phí quản lý kinh doanh phân bổ cho giao dịch bên ngoài</b></td>
            <td class="align-c"><b>12a</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct12a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct12a"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct12a"/></td>
        </tr>    
        <tr>
            <td><b>- Chi phí quản lý kinh doanh phân bổ cho giao dịch nội bộ</b></td>
            <td class="align-c"><b>12b</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct12b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct12b"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct12b"/></td>
        </tr>   
                                <tr>
            <td><b>6. Kết quả hoạt động sản xuất kinh doanh(20=10-11-12)</b></td>
            <td class="align-c"><b>20</b></td>
            <td class="align-l"><xsl:value-of select="$pluc01/ThuyetMinh/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamNay/ct20"/></td>
            <td class="number align-r"><xsl:value-of select="$pluc01/NamTruoc/ct20"/></td>
        </tr>   
        <tr>
            <td><b>- Kết quả hoạt động kinh doanh của giao dịch bên ngoài</b></td>
            <td class="align-c"><b>20a</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct20a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct20a"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct20a"/></b></td>
        </tr>
        <tr>
            <td><b>- Kết quả hoạt động kinh doanh của giao dịch nội bộ</b></td>
            <td class="align-c"><b>20b</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct20b"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct20b"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct20b"/></b></td>
        </tr>		
		<tr>
            <td><b>7. Thu nhập khác</b></td>
            <td class="align-c"><b>31</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct31"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct31"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct31"/></b></td>
        </tr>
        <tr>
            <td><b>8. Chi phí khác</b></td>
            <td class="align-c"><b>32</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct32"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct32"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct32"/></b></td>
        </tr>
       <tr>
            <td><b>9. Lợi nhuận khác (40 = 31 - 32)</b></td>
            <td class="align-c"><b>40</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct40"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct40"/></b></td>
        </tr>
        <tr>
            <td><b>10. Lợi nhuận kế toán trước thuế (50 = 20 + 40)</b></td>
            <td class="align-c"><b>50</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct50"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct50"/></b></td>
        </tr>
		<tr>
            <td><b>11. Chi phí thuế TNDN</b></td>
            <td class="align-c"><b>51</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct51"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct51"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct51"/></b></td>
        </tr>
		<tr>
            <td><b>12. Lợi nhuận sau thuế thu nhập doanh nghiệp (60 = 50- 51)</b></td>
            <td class="align-c"><b>60</b></td>
            <td class="align-l"><b><xsl:value-of select="$pluc01/ThuyetMinh/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamNay/ct60"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$pluc01/NamTruoc/ct60"/></b></td>
        </tr>
    </table>
 </div>	
 </div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC71">   
</xsl:call-template>
<div id="sigDiv"/>
</td>
</tr>
</table>
</xsl:if>
</xsl:template>		
</xsl:stylesheet>