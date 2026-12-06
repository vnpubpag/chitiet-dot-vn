<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-QDAD-HDDT">
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
			<colgroup>
				<col width="800px"/>
				<col width="800px"/>
				<col width="800px"/>
			</colgroup>
				<tr>
					<td class="tentkhai">
						<xsl:value-of select="$ttkthue/TKhaiThue/tenTKhai"/>
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<xsl:value-of select="$ghuchuTK"/>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-QDAD-HDDT">
<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<br/>
        <table>
	        <colgroup>
				<col width="400px"/>
				<col width="400px"/>
				<col width="400px"/>
			</colgroup>
	            <tr>
	                <td><i>Nơi nhận:</i></td>
					<td class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i></td>
				</tr>
				<tr>
                    <td>- Cơ quan thuế trực tiếp quản lý (Cục, Chi cục…);</td>
					<td class="align-c"><b>GIÁM ĐỐC</b></td>
				</tr>
				<tr>
                    <td>- Như Điều 4 (để thực hiện);</td>
					<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ tên)</i></td>
				</tr>
				<tr>
                    <td>- Lãnh đạo đơn vị;</td>
					<td class="align-c"><xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
				</tr>
				<tr>
                    <td>- Lưu</td>
					<td/>
				</tr>
		</table>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="''"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-QDAD-HDDT">
		<xsl:with-param name="mauTKhai" select="''"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="' (Ban hành kèm theo Thông tư số 32/2011/TT-BTC ngày 14/3/2011 của Bộ Tài chính) '"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
			<div class="align-c">-----------------</div>
			<div class="align-c"><b>GIÁM ĐỐC <xsl:value-of select="$tkchinh/CanCu/giamDoc"/></b></div>
			<div>         Căn cứ Thông tư số 32/2011/TT-BTC ngày 14/3/2011 của Bộ Tài chính hướng dẫn về khởi tạo, phát hành và sử dụng hoá đơn điện tử bán hàng hóa, cung ứng dịch vụ; </div>
			<div>         Căn cứ Quyết định thành lập (hoặc Giấy đăng ký kinh doanh) số <xsl:value-of select="$tkchinh/CanCu/quyetDinhTLapSo"/></div>
			<div>         Xét đề nghị của <xsl:value-of select="$tkchinh/CanCu/deNghiCua"/></div>
			<div class="align-c"><b>QUYẾT ĐỊNH:</b></div>
			<div><b>         Điều 1. </b>Áp dụng hình thức hóa đơn điện tử trong đơn vị từ ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/QuyetDinh/Dieu1/ngayApDung,'dd/mm/yyyy')"/> trên cơ sở hệ thống thiết bị và các bộ phận kỹ thuật liên quan như sau:</div>
			<div>         - Tên hệ thống thiết bị (tên các phương tiện điện tử), tên phần mềm ứng dụng dùng để khởi tạo, lập hoá đơn điện tử <xsl:value-of select="$tkchinh/QuyetDinh/Dieu1/tenHeThongTBi"/></div>
			<div>         - Bộ phận kỹ thuật hoặc tên nhà cung ứng dịch vụ chịu trách nhiệm về mặt kỹ thuật hoá đơn điện tử, phần mềm ứng dụng <xsl:value-of select="$tkchinh/QuyetDinh/Dieu1/boPhanKyThuat"/></div>
			<div><b>         Điều 2. </b>Mẫu các loại hoá đơn điện tử và mục đích sử dụng của mỗi loại hoá đơn<i> (liệt kê chi tiết): </i> <xsl:value-of select="$tkchinh/QuyetDinh/Dieu2/chiTietHoaDon"/></div>
			<table class="tkhai_table">
             <tr>
				<td class="align-c"><b>STT</b></td>
				<td class="align-c" colspan="2"><b>Mẫu hóa đơn điện tử</b></td>
				<td class="align-c" colspan="2"><b>Mục đích sử dụng</b></td>
			 </tr>
			  <xsl:for-each select="$tkchinh/QuyetDinh/Dieu2/BangChiTietHoaDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l" colspan="2"><xsl:value-of select="chiTietHoaDon"/></td>
								<td class="align-l" colspan="2"><xsl:value-of select="mucDichSDung"/></td>
							</tr>
						</xsl:for-each>
			 </table>
			<div><b>         Điều 3. </b><xsl:value-of select="$tkchinh/QuyetDinh/Dieu3/quyTrinh"/></div>
				<div><b>         Điều 4. </b><xsl:value-of select="$tkchinh/QuyetDinh/Dieu4/trachNhiem"/></div>
			<div><b>         Điều 5. </b>Quyết định này có hiệu lực thi hành kể từ ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/QuyetDinh/Dieu5/ngayHieuLuc,'dd/mm/yyyy')"/>. Lãnh đạo các bộ phận kế toán, bộ phận bán hàng, bộ phận kỹ thuật,… chịu trách nhiệm triển khai, thực hiện Quyết định này./.</div>
		
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter-QDAD-HDDT"/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>	
      	</xsl:template>		
</xsl:stylesheet>