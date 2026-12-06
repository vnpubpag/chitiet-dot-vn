<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-BCTC41_Nam">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC41_Nam">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> <br/>

			</table>
		</div>
	</xsl:template><xsl:template name="BieuNguDatNuoc_BCTC41_Nam">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		
		
		<table>
			<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
						<p>TÊN CƠ QUAN CẤP TRÊN: <xsl:value-of select="$tkchinh/tendonvicaptren"/></p>
						<p><b>ĐƠN VỊ BÁO CÁO: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/></b></p>
					</td>
					<tr>
						<td style="width:30%;text-align:center">
							<b>Mẫu số: B01-BCTC/XH-TT</b>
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
						<b>BÁO CÁO TÌNH HÌNH TÀI CHÍNH</b>				
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					Tại ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
			</table>
		</table>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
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
		 <xsl:call-template name="tkhaiHeader-BCTC41_Nam">
		<xsl:with-param name="mauTKhai" select="'B01 - DNSS'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
   
<div class="ndungtkhai_div">
<div class="content">
	<br/>
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c"><b>STT</b></td>
			<td class="align-c"><b>Chỉ tiêu</b></td>
            <td class="align-c"><b>Mã số</b></td>
			<td class="align-c"><b>Thuyết minh</b></td>
            <td class="align-c"><b>Số cuối năm </b></td>
            <td class="align-c"><b>Số đầu năm </b></td>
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
           <td/>
		   <td class="align-c"><b>TÀI SẢN</b></td>
		   <td/>
		   <td/>
		   <td/>
		   <td/>
        </tr>
		<tr>
           <td class="align-c"><b>I</b></td>
		   <td><b>Tiền và các khoản tương đương tiền</b></td>
		   <td class="align-c"><b>100</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct100"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct100)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct100)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Tiền</td>
            <td class="align-c">101</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct101"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct101)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct101)"/></td>
        </tr>     
		<tr>
            <td class="align-c">2</td>
			<td>Các khoản tương đương tiền</td>
            <td class="align-c">102</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct102"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct102)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct102)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b>II</b></td>
		   <td><b>Đầu tư tài chính</b></td>
		   <td class="align-c"><b>110</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct110"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct110)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct110)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Trái phiếu Chính phủ</td>
            <td class="align-c">111</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct111"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct111)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct111)"/></td>
        </tr>     
		<tr>
            <td class="align-c">2</td>
			<td>Tiền gửi tiết kiệm</td>
            <td class="align-c">112</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct112"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct112)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct112)"/></td>
        </tr>  
		<tr>
            <td class="align-c">3</td>
			<td>Đầu tư khác</td>
            <td class="align-c">113</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct113"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct113)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct113)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b>III</b></td>
		   <td><b>Các khoản phải thu</b></td>
		   <td class="align-c"><b>120</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct120"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct120)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct120)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Phải thu của khách hàng</td>
            <td class="align-c">121</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct121"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct121)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct121)"/></td>
        </tr>     
		<tr>
            <td class="align-c">2</td>
			<td>Trả trước cho người bán</td>
            <td class="align-c">122</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct122"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct122)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct122)"/></td>
        </tr>  
		<tr>
            <td class="align-c">3</td>
			<td>Các khoản chi hộ</td>
            <td class="align-c">123</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct123"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct123)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct123)"/></td>
        </tr> 
		<tr>
            <td class="align-c">4</td>
			<td>Các khoản chi hộ</td>
            <td class="align-c">124</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct124"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct124)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct124)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b>IV</b></td>
		   <td><b>Hàng tồn kho</b></td>
		   <td class="align-c"><b>130</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct130"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct130)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct130)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Hàng tồn kho cho hoạt động xã hội, từ thiện</td>
            <td class="align-c">131</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct131"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct131)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct131)"/></td>
        </tr>     
		<tr>
            <td class="align-c">2</td>
			<td>Hàng tồn kho khác</td>
            <td class="align-c">132</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct132"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct132)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct132)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b>V</b></td>
		   <td><b>Tài sản cố định</b></td>
		   <td class="align-c"><b>140</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct140"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct140)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct140)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Tài sản cố định hữu hình</td>
            <td class="align-c">141</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct141"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct141)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct141)"/></td>
        </tr>     
		<tr>
            <td class="align-c"/>
			<td>- Nguyên giá</td>
            <td class="align-c">142</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct142"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct142)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct142)"/></td>
        </tr> 
		<tr>
            <td class="align-c"/>
			<td>- Khấu hao và hao mòn lũy kế</td>
            <td class="align-c">143</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct143"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct143)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct143)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2</td>
			<td>Tài sản cố định vô hình</td>
            <td class="align-c">144</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct144"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct144)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct144)"/></td>
        </tr>
		<tr>
            <td class="align-c"/>
			<td>- Nguyên giá</td>
            <td class="align-c">145</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct145"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct145)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct145)"/></td>
        </tr> 
		<tr>
            <td class="align-c"/>
			<td>- Khấu hao và hao mòn lũy kế</td>
            <td class="align-c">146</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct146"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct146)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct146)"/></td>
        </tr>
		<tr>
           <td class="align-c"><b>VI</b></td>
		   <td><b>Xây dựng cơ bản dở dang</b></td>
		   <td class="align-c"><b>150</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct150"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct150)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct150)"/></b></td>
        </tr>
		<tr>
           <td class="align-c"><b>VII</b></td>
		   <td><b>Tài sản khác</b></td>
		   <td class="align-c"><b>160</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct160"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct160)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct160)"/></b></td>
        </tr>
		 <tr>
           <td class="align-c"/>
		   <td class="align-c"><b>TỔNG CỘNG TÀI SẢN</b></td>
		   <td class="align-c"><b>200</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct200"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct200)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct200)"/></b></td>
        </tr>
		 <tr>
           <td/>
		   <td class="align-c"><b>NGUỒN VỐN</b></td>
		   <td/>
		   <td/>
		   <td/>
		   <td/>
        </tr>
		<tr>
           <td class="align-c"><b>I</b></td>
		   <td><b>NỢ PHẢI TRẢ</b></td>
		   <td class="align-c"><b>300</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct300"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct300)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct300)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Phải trả nhà cung cấp</td>
            <td class="align-c">301</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct301"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct301)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct301)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2</td>
			<td>Các khoản nhận trước của khách hàng</td>
            <td class="align-c">302</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct302"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct302)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct302)"/></td>
        </tr> 
		<tr>
            <td class="align-c">3</td>
			<td>Phải trả nợ vay</td>
            <td class="align-c">303</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct303"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct303)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct303)"/></td>
        </tr> 
		<tr>
            <td class="align-c">4</td>
			<td>Các khoản thu hộ</td>
            <td class="align-c">304</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct304"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct304)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct304)"/></td>
        </tr> 
		<tr>
            <td class="align-c">5</td>
			<td>Các khoản nợ phải trả khác</td>
            <td class="align-c">305</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct305"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct305)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct305)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b>II</b></td>
		   <td><b>TÀI SẢN THUẦN</b></td>
		   <td class="align-c"><b>350</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct350"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct350)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct350)"/></b></td>
        </tr>
        <tr>
            <td class="align-c">1</td>
			<td>Nguồn vốn góp</td>
            <td class="align-c">351</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct351"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct351)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct351)"/></td>
        </tr> 
		<tr>
            <td class="align-c">2</td>
			<td>Thặng dư /thâm hụt lũy kế</td>
            <td class="align-c">352</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct352"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct352)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct352)"/></td>
        </tr> 
		<tr>
            <td class="align-c">3</td>
			<td>Nguồn vốn hoạt động xã hội, từ thiện</td>
            <td class="align-c">353</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct353"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct353)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct353)"/></td>
        </tr> 
		<tr>
            <td class="align-c">4</td>
			<td>Nguồn vốn quản lý bộ máy</td>
            <td class="align-c">354</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct354"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct354)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct354)"/></td>
        </tr> 
		<tr>
            <td class="align-c">5</td>
			<td>Tài sản thuần khác</td>
            <td class="align-c">355</td>
			<td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct355"/></td>						
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct355)"/></td>
            <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct355)"/></td>
        </tr> 
		<tr>
           <td class="align-c"><b/></td>
		   <td class="align-c"><b>TỔNG CỘNG NGUỒN VỐN</b></td>
		   <td class="align-c"><b>400</b></td>
		   <td class="align-c"><xsl:value-of select="$tkchinh/ThuyetMinh/ct400"/></td>	
		   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoCuoiNam/ct400)"/></b></td>
           <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoDauNam/ct400)"/></b></td>
        </tr>
	
	</table> 
		<br/>
		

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
<br/><br/><br/>
		
</xsl:template>		
</xsl:stylesheet>