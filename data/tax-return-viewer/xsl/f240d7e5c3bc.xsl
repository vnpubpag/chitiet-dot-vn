<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-BCTC99_GND_DD">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc_BCTC99_GND_DD">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> <br/>

			</table>
		</div>
	</xsl:template><xsl:template name="BieuNguDatNuoc_BCTC99_GND_DD">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		
		
		<table>
			<table class="ttinnnt_table">
				<tr>
					<td class="align-l" rowSpan="2">
						<p><b>Đơn vị báo cáo: </b> <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
						<p><b>Địa chỉ: </b> <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, 
						<xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					</td>
					<tr>
						<td style="width:30%;text-align:center">
							<b>Mẫu số B01a - DN</b>
							<br/><i>(Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính)</i>
						</td>
					</tr>
				</tr>
				
				<tr>
					<td class="align-c" colspan="2">
						<br/>
						<b>BÁO CÁO TÌNH HÌNH TÀI CHÍNH GIỮA NIÊN ĐỘ<br/>(Dạng đầy đủ)</b>	
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
						Tại ngày <xsl:value-of select="ihtkk:stringDatetime($denNgay,'dd')"/> 
						tháng <xsl:value-of select="ihtkk:stringDatetime($denNgay,'mm')"/> 
						năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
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
 <xsl:template name="tkhaiFooter-BCTC99_GND">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
			<table width="100%">
				<td class="align-c" width="30%">								
                                    <b>Người lập</b><br/>(Ký, họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/nguoiLapBieu"/>
									<br/>
				</td>       
				<td class="align-c" width="30%">								
                                    <b>Kế toán trưởng </b><br/>(Ký,  họ tên) 
									<br/><xsl:value-of select="$tkchinh/PhanKy/keToanTruong"/>
									<br/>
				</td>       
				<td class="align-c" width="40%">								
                                    <i>Phê duyệt ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'dd')"/> 
									tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'mm')"/> 
									năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/PhanKy/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>(Ký, họ tên, đóng dấu) </i>
									<br/><xsl:value-of select="$tkchinh/PhanKy/NguoiDaiDien"/>
									<br/>
				</td>
			</table>		
				
		</div>
	</xsl:template>    
  
 
 	<xsl:template match="/">


			<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
			<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 99/2025/TT-BTC ngày 27 tháng 10 năm 2025 của Bộ trưởng Bộ Tài chính'"/>
			<xsl:call-template name="tkhaiHeader-BCTC99_GND_DD">
				<xsl:with-param name="mauTKhai" select="'Mẫu số B01a - DN'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
				<xsl:with-param name="ghuchuTK" select="''"/>
			</xsl:call-template>
 
 
	<div class="ndungtkhai_div">
		<div class="content">

			<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
			<table class="tkhai_table">
				<tr>
					<td class="align-c"><b>TÀI SẢN</b></td>
					<td class="align-c"><b>Mã số</b></td>
					<td class="align-c"><b>Thuyết minh</b></td>
					<td class="align-c"><b>Số cuối quý</b></td>
					<td class="align-c"><b>Số đầu năm</b></td>
				</tr>
				<tr>
					<td class="align-c"><b>1</b></td>
					<td class="align-c"><b>2</b></td>
					<td class="align-c"><b>3</b></td>
					<td class="align-c"><b>4</b></td>
					<td class="align-c"><b>5</b></td>
				</tr>

				<tr>
					<td><b>A - TÀI SẢN NGẮN HẠN <br/>(100)=110+120+130+140+150</b></td>
					<td class="align-c"><b>100</b></td>
					<td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct100"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct100"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct100"/></b></td>
				</tr>
				<tr>
					<td><b>I. Tiền và các khoản tương đương tiền</b></td>
					<td class="align-c"><b>110</b></td>
					<td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct110"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct110"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct110"/></b></td>
				</tr>
        <tr>
            <td>1. Tiền</td>
            <td class="align-c">111</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct111"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct111"/></td>
        </tr>
        <tr>
            <td>2. Các khoản tương đương tiền</td>
            <td class="align-c">112</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct112"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct112"/></td>
        </tr>
        <tr>
            <td><b>II. Đầu tư tài chính ngắn hạn</b></td>
            <td class="align-c"><b>120</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct120"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct120"/></b></td>
        </tr>
        <tr>
            <td>1. Chứng khoán kinh doanh</td>
            <td class="align-c">121</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct121"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct121"/></td>
        </tr>
        <tr>
            <td>2. Dự phòng giảm giá chứng khoán kinh doanh (*)</td>
            <td class="align-c">122</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct122"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct122"/></td>
        </tr>
        <tr>
            <td>3. Đầu tư nắm giữ đến ngày đáo hạn ngắn hạn</td>
            <td class="align-c">123</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct123"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct123"/></td>
        </tr>
		<tr>
            <td>4. Dự phòng đầu tư nắm giữ đến ngày đáo hạn ngắn hạn (*)</td>
            <td class="align-c">124</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct124"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct124"/></td>
        </tr>
		<tr>
            <td>5. Đầu tư ngắn hạn khác</td>
            <td class="align-c">125</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct125"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct125"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng tổn thất các khoản đầu tư ngắn hạn khác (*)</td>
            <td class="align-c">126</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct126"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct126"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct126"/></td>
        </tr>
        
		<tr>
            <td><b>III. Các khoản phải thu ngắn hạn</b></td>
            <td class="align-c"><b>130</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct130"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct130"/></b></td>
        </tr>
		<tr>
            <td>1. Phải thu ngắn hạn của khách hàng</td>
            <td class="align-c">131</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct131"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct131"/></td>
        </tr>
		<tr>
            <td>2. Trả trước cho người bán ngắn hạn</td>
            <td class="align-c">132</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct132"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct132"/></td>
        </tr>
		<tr>
            <td>3. Phải thu nội bộ ngắn hạn</td>
            <td class="align-c">133</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct133"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct133"/></td>
        </tr>
		<tr>
            <td>4. Phải thu theo tiến độ hợp đồng xây dựng</td>
            <td class="align-c">134</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct134"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct134"/></td>
        </tr>
		<tr>
            <td>5. Phải thu ngắn hạn khác</td>
            <td class="align-c">135</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct135"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct135"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng phải thu ngắn hạn khó đòi (*)</td>
            <td class="align-c">136</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct136"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct136"/></td>
        </tr>
		<tr>
            <td>7. Tài sản thiếu chờ xử lý</td>
            <td class="align-c">137</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct137"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct137"/></td>
        </tr>
		<tr>
            <td><b>IV. Hàng tồn kho</b></td>
            <td class="align-c"><b>140</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct140"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct140"/></b></td>
        </tr>
        <tr>
            <td>1. Hàng tồn kho</td>
            <td class="align-c">141</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct141"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct141"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct141"/></td>
        </tr>
		<tr>
            <td>2. Dự phòng giảm giá hàng tồn kho (*)</td>
            <td class="align-c">142</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct142"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct142"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct142"/></td>
        </tr>
		
        <tr>
            <td><b>V. Tài sản sinh học ngắn hạn</b></td>
            <td class="align-c"><b>150</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct150"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct150"/></b></td>
        </tr>
		<tr>
            <td>1. Súc vật nuôi lấy sản phẩm một lần ngắn hạn</td>
            <td class="align-c">151</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct151"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct151"/></td>
        </tr>
        <tr>
            <td>2. Cây trồng theo mùa vụ hoặc lấy sản phẩm một lần ngắn hạn</td>
            <td class="align-c">152</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct152"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct152"/></td>
        </tr>
        <tr>
            <td>3. Dự phòng tổn thất tài sản sinh học ngắn hạn (*)</td>
            <td class="align-c">153</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct153"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct153"/></td>
        </tr>
       <tr>
            <td><b>VI. Tài sản ngắn hạn khác</b></td>
            <td class="align-c"><b>160</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct160"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct160"/></b></td>
        </tr>
        <tr>
            <td>1. Chi phí chờ phân bổ ngắn hạn</td>
            <td class="align-c">161</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct161"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct161"/></td>
        </tr>
          <tr>
            <td>2. Thuế GTGT được khấu trừ</td>
            <td class="align-c">162</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct162"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct162"/></td>
        </tr>   
        <tr>
            <td>3. Thuế và các khoản khác phải thu Nhà nước</td>
            <td class="align-c">163</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct163"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct163"/></td>
        </tr>
		<tr>
            <td>4. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">164</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct164"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct164"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct164"/></td>
        </tr>
		<tr>
            <td>5. Tài sản ngắn hạn khác</td>
            <td class="align-c">165</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct165"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct165"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct165"/></td>
        </tr>
		<tr>
					<td class="align-c"><b>B - TÀI SẢN DÀI HẠN</b></td>
					<td class="align-c"><b>200</b></td>
					<td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct200"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct200"/></b></td>
					<td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct200"/></b></td>
		</tr>
		<tr>
            <td><b>I. Các khoản phải thu dài hạn</b></td>
            <td class="align-c"><b>210</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct210"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct210"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct210"/></b></td>
        </tr>
		<tr>
            <td>1. Phải thu dài hạn của khách hàng</td>
            <td class="align-c">211</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct211"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct211"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct211"/></td>
        </tr>
		<tr>
            <td>2. Trả trước cho người bán dài hạn</td>
            <td class="align-c">212</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct212"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct212"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct212"/></td>
        </tr>
		<tr>
            <td>3. Vốn kinh doanh ở đơn vị trực thuộc</td>
            <td class="align-c">213</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct213"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct213"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct213"/></td>
        </tr>
		<tr>
            <td>4. Phải thu nội bộ dài hạn</td>
            <td class="align-c">214</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct214"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct214"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct214"/></td>
        </tr>
		<tr>
            <td>5. Phải thu dài hạn khác</td>
            <td class="align-c">215</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct215"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct215"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct215"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng phải thu dài hạn khó đòi (*)</td>
            <td class="align-c">216</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct216"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct216"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct216"/></td>
        </tr>
		
        <tr>
            <td><b>II. Tài sản cố định</b></td>
            <td class="align-c"><b>220</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct220"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct220"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct220"/></b></td>
        </tr>
		<tr>
            <td>1. Tài sản cố định hữu hình</td>
            <td class="align-c">221</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct221"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct221"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct221"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">222</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct222"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct222"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct222"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">223</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct223"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct223"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct223"/></td>
        </tr>
		<tr>
            <td>2. Tài sản cố định thuê tài chính</td>
            <td class="align-c">224</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct224"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct224"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct224"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">225</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct225"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct225"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct225"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">226</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct226"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct226"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct226"/></td>
        </tr>
		<tr>
            <td>3. Tài sản cố định vô hình</td>
            <td class="align-c">227</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct227"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct227"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct227"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">228</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct228"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct228"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct228"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">229</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct229"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct229"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct229"/></td>
        </tr>
			
		<tr>
            <td><b>III. Tài sản sinh học dài hạn</b></td>
            <td class="align-c"><b>230</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct230"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct230"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct230"/></b></td>
        </tr>
		<tr>
            <td>1. Súc vật nuôi cho sản phẩm định kỳ</td>
            <td class="align-c">231</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct231"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct231"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct231"/></td>
        </tr>
		<tr>
            <td>a) Súc vật nuôi cho sản phẩm định kỳ chưa đến giai đoạn trưởng thành</td>
            <td class="align-c">232</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct232"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct232"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct232"/></td>
        </tr>
		<tr>
            <td>b) Súc vật nuôi cho sản phẩm định kỳ đến giai đoạn trưởng thành</td>
            <td class="align-c">233</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct233"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct233"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct233"/></td>
        </tr>
		<tr>
            <td>- Nguyên giá</td>
            <td class="align-c">234</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct234"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct234"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct234"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">235</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct235"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct235"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct235"/></td>
        </tr>
		<tr>
            <td>2. Súc vật nuôi lấy sản phẩm một lần dài hạn</td>
            <td class="align-c">236</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct236"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct236"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct236"/></td>
        </tr>
		<tr>
            <td>3. Cây trồng theo mùa vụ hoặc lấy sản phẩm một lần dài hạn</td>
            <td class="align-c">237</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct237"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct237"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct237"/></td>
        </tr>
		<tr>
            <td>4. Dự phòng tổn thất tài sản sinh học dài hạn (*)</td>
            <td class="align-c">238</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct238"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct238"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct238"/></td>
        </tr>
        <tr>
            <td><b>IV. Bất động sản đầu tư</b></td>
            <td class="align-c"><b>240</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct240"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct240"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct240"/></b></td>
        </tr>
        <tr>
            <td>- Nguyên giá</td>
            <td class="align-c">241</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct241"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct241"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct241"/></td>
        </tr>
		<tr>
            <td>- Giá trị hao mòn lũy kế (*)</td>
            <td class="align-c">242</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct242"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct242"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct242"/></td>
        </tr>
		<tr>
            <td><b>V. Tài sản dở dang dài hạn</b></td>
            <td class="align-c"><b>250</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct250"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct250"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct250"/></b></td>
        </tr>
        <tr>
            <td>1. Chi phí sản xuất, kinh doanh dở dang dài hạn</td>
            <td class="align-c">251</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct251"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct251"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct251"/></td>
        </tr>
		<tr>
            <td>2. Chi phí xây dựng cơ bản dở dang</td>
            <td class="align-c">252</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct252"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct252"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct252"/></td>
        </tr>
		<tr>
            <td><b>VI. Đầu tư tài chính dài hạn</b></td>
            <td class="align-c"><b>260</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct260"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct260"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct260"/></b></td>
        </tr>
        <tr>
            <td>1. Đầu tư vào công ty con</td>
            <td class="align-c">261</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct261"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct261"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct261"/></td>
        </tr>
		<tr>
            <td>2. Đầu tư vào công ty liên doanh, liên kết</td>
            <td class="align-c">262</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct262"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct262"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct262"/></td>
        </tr>
		<tr>
            <td>3. Đầu tư góp vốn vào đơn vị khác</td>
            <td class="align-c">263</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct263"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct263"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct263"/></td>
        </tr>
		<tr>
            <td>4. Dự phòng tổn thất đầu tư vào đơn vị khác dài hạn (*)</td>
            <td class="align-c">264</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct264"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct264"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct264"/></td>
        </tr>
		<tr>
            <td>5. Đầu tư nắm giữ đến ngày đáo hạn dài hạn</td>
            <td class="align-c">265</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct265"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct265"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct265"/></td>
        </tr>
		<tr>
            <td>6. Dự phòng đầu tư nắm giữ đến ngày đáo hạn dài hạn (*)</td>
            <td class="align-c">266</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct266"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct266"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct266"/></td>
        </tr>
		<tr>
            <td><b>VII. Tài sản dài hạn khác</b></td>
            <td class="align-c"><b>270</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct270"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct270"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct270"/></b></td>
        </tr>
		
		<tr>
            <td>1. Chi phí chờ phân bổ dài hạn</td>
            <td class="align-c">271</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct271"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct271"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct271"/></td>
        </tr>
        <tr>
            <td>2. Tài sản thuế thu nhập hoãn lại</td>
            <td class="align-c">272</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct272"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct272"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct272"/></td>
        </tr>
        <tr>
            <td>3. Thiết bị, vật tư, phụ tùng thay thế dài hạn</td>
            <td class="align-c">273</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct273"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct273"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct273"/></td>
        </tr>
       <tr>
            <td>4. Tài sản dài hạn khác</td>
            <td class="align-c">274</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct274"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct274"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct274"/></td>
        </tr>
        <tr>
            <td class="align-c"><b>TỔNG CỘNG TÀI SẢN (280 = 100 + 200)</b></td>
            <td class="align-c"><b>280</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct280"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct280"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct280"/></b></td>
        </tr>
       
        <tr>
            <td class="align-c"><b>C - NỢ PHẢI TRẢ</b></td>
            <td class="align-c"><b>300</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct300"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct300"/></b></td>
        </tr>
        <tr>
            <td><b>I. Nợ ngắn hạn</b></td>
            <td class="align-c"><b>310</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct310"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct310"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct310"/></b></td>
        </tr>
        <tr>
            <td>1. Phải trả người bán ngắn hạn</td>
            <td class="align-c">311</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct311"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct311"/></td>
        </tr>
        <tr>
            <td>2. Người mua trả tiền trước ngắn hạn</td>
            <td class="align-c">312</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct312"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct312"/></td>
        </tr>
        <tr>
            <td>3. Phải trả cổ tức, lợi nhuận</td>
            <td class="align-c">313</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct313"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct313"/></td>
        </tr>
		<tr>
            <td>4. Thuế và các khoản phải nộp Nhà nước ngắn hạn</td>
            <td class="align-c">314</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct314"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct314"/></td>
        </tr>
		<tr>
            <td>5. Phải trả người lao động</td>
            <td class="align-c">315</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct315"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct315"/></td>
        </tr>
        <tr>
            <td>6. Chi phí phải trả ngắn hạn</td>
            <td class="align-c">316</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct316"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct316"/></td>
        </tr>
        
        <tr>
            <td>7. Phải trả nội bộ ngắn hạn</td>
            <td class="align-c">317</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct317"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct317"/></td>
        </tr>
        <tr>
            <td>8. Phải trả theo tiến độ hợp đồng xây dựng ngắn hạn</td>
            <td class="align-c">318</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct318"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct318"/></td>
        </tr>
        <tr>
            <td>9. Doanh thu chờ phân bổ ngắn hạn</td>
            <td class="align-c">319</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct319"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct319"/></td>
        </tr>
        
       <tr>
            <td>10. Phải trả ngắn hạn khác</td>
            <td class="align-c">320</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct320"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct320"/></td>
        </tr>
        <tr>
            <td>11. Vay và nợ thuê tài chính ngắn hạn</td>
            <td class="align-c">321</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct321"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct321"/></td>
        </tr>
		<tr>
            <td>12. Dự phòng phải trả ngắn hạn</td>
            <td class="align-c">322</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct322"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct322"/></td>
        </tr>
		<tr>
            <td>13. Quỹ khen thưởng, phúc lợi</td>
            <td class="align-c">323</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct323"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct323"/></td>
        </tr>
		<tr>
            <td>14. Quỹ bình ổn giá</td>
            <td class="align-c">324</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct324"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct324"/></td>
        </tr>
		<tr>
            <td>15. Giao dịch mua bán lại trái phiếu Chính phủ</td>
            <td class="align-c">325</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct325"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct325"/></td>
        </tr>
		<tr>
            <td><b>II. Nợ dài hạn</b></td>
            <td class="align-c"><b>330</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct330"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct330"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct330"/></b></td>
        </tr>
		<tr>
            <td>1. Phải trả người bán dài hạn</td>
            <td class="align-c">331</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct331"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct331"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct331"/></td>
        </tr>
		<tr>
            <td>2. Người mua trả tiền trước dài hạn</td>
            <td class="align-c">332</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct332"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct332"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct332"/></td>
        </tr>
		<tr>
            <td>3. Thuế và các khoản phải nộp Nhà nước dài hạn</td>
            <td class="align-c">333</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct333"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct333"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct333"/></td>
        </tr>
		<tr>
            <td>4. Chi phí phải trả dài hạn</td>
            <td class="align-c">334</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct334"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct334"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct334"/></td>
        </tr>
		<tr>
            <td>5. Phải trả nội bộ về vốn kinh doanh</td>
            <td class="align-c">335</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct335"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct335"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct335"/></td>
        </tr>
		<tr>
            <td>6. Phải trả nội bộ dài hạn</td>
            <td class="align-c">336</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct336"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct336"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct336"/></td>
        </tr>
		<tr>
            <td>7. Doanh thu chờ phân bổ dài hạn</td>
            <td class="align-c">337</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct337"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct337"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct337"/></td>
        </tr>
		<tr>
            <td>8. Phải trả dài hạn khác</td>
            <td class="align-c">338</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct338"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct338"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct338"/></td>
        </tr>
		<tr>
            <td>9. Vay và nợ thuê tài chính dài hạn</td>
            <td class="align-c">339</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct339"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct339"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct339"/></td>
        </tr>
		<tr>
            <td>10. Trái phiếu chuyển đổi</td>
            <td class="align-c">340</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct340"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct340"/></td>
        </tr>
		<tr>
            <td>11. Cổ phiếu ưu đãi</td>
            <td class="align-c">341</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct341"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct341"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct341"/></td>
        </tr>
		<tr>
            <td>12. Thuế thu nhập hoãn lại phải trả</td>
            <td class="align-c">342</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct342"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct342"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct342"/></td>
        </tr>
		<tr>
            <td>13. Dự phòng phải trả dài hạn</td>
            <td class="align-c">343</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct343"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct343"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct343"/></td>
        </tr>
		<tr>
            <td>14. Quỹ phát triển khoa học và công nghệ</td>
            <td class="align-c">344</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct344"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct344"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct344"/></td>
        </tr>
		<tr>
            <td class="align-c"><b>D - VỐN CHỦ SỞ HỮU</b></td>
            <td class="align-c"><b>400</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct400"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct400"/></b></td>
        </tr>
		<tr>
            <td>1. Vốn góp của chủ sở hữu</td>
            <td class="align-c">411</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct411"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct411"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu phổ thông có quyền biểu quyết</td>
            <td class="align-c">411a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct411a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct411a"/></td>
        </tr>
		<tr>
            <td>- Cổ phiếu ưu đãi</td>
            <td class="align-c">411b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct411b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct411b"/></td>
        </tr>
		<tr>
            <td>2. Thặng dư vốn</td>
            <td class="align-c">412</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct412"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct412"/></td>
        </tr>
		<tr>
            <td>3. Quyền chọn chuyển đổi trái phiếu</td>
            <td class="align-c">413</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct413"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct413"/></td>
        </tr>
		<tr>
            <td>4. Vốn khác của chủ sở hữu</td>
            <td class="align-c">414</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct414"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct414"/></td>
        </tr>
		<tr>
            <td>5. Cổ phiếu mua lại của chính mình (*)</td>
            <td class="align-c">415</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct415"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct415"/></td>
        </tr>
		<tr>
            <td>6. Chênh lệch đánh giá lại tài sản</td>
            <td class="align-c">416</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct416"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct416"/></td>
        </tr>
		<tr>
            <td>7. Chênh lệch tỷ giá hối đoái</td>
            <td class="align-c">417</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct417"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct417"/></td>
        </tr>
		<tr>
            <td>8. Quỹ đầu tư phát triển</td>
            <td class="align-c">418</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct418"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct418"/></td>
        </tr>
		<tr>
            <td>9. Quỹ khác thuộc vốn chủ sở hữu</td>
            <td class="align-c">419</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct419"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct419"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct419"/></td>
        </tr>
		<tr>
            <td>10. Lợi nhuận sau thuế chưa phân phối</td>
            <td class="align-c">420</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct420"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct420"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối lũy kế đến cuối kỳ trước</td>
            <td class="align-c">420a</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct420a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct420a"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct420a"/></td>
        </tr>
		<tr>
            <td>- LNST chưa phân phối kỳ này</td>
            <td class="align-c">420b</td>
            <td class="align-l"><xsl:value-of select="$tkchinh/ThuyetMinh/ct420b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct420b"/></td>
            <td class="number align-r"><xsl:value-of select="$tkchinh/SoDauNam/ct420b"/></td>
        </tr>
		<tr>
            <td class="align-c"><b>TỔNG CỘNG NGUỒN VỐN (440 = 300 + 440)</b></td>
            <td class="align-c"><b>440</b></td>
            <td class="align-l"><b><xsl:value-of select="$tkchinh/ThuyetMinh/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoCuoiQuy/ct440"/></b></td>
            <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/SoDauNam/ct440"/></b></td>
        </tr>

			</table>
		</div>	
	</div>
    <br/><br/>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC99_GND">   
</xsl:call-template>

<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
	
</xsl:stylesheet>