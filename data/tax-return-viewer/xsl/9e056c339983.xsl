<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-BC26">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
       
        <div class="header_div">			
            <table class="tb_header">						
                 <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>	
                       
                    </td>
                </tr>
                <tr>
                    <td>	
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>1. Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>2. Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>3. Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></b>
                                </td>
                            </tr>
                        </table>
                    </td>
                </tr>
            </table>
        </div>
    </xsl:template>
	
	
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo quyết định số 30/2001/QĐ-BTC ngày 13 tháng 04 năm 2001 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-BC26">
		<xsl:with-param name="mauTKhai" select="'BC08/AC'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
	        <div class="align-r"><i>Đơn vị tính: Số</i></div><br/>
            <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Ký hiệu Chứng từ</b></td>
							<td class="align-c" rowspan="2"><b>Tên ấn chỉ</b></td>
							<td class="align-c" rowspan="2"><b>Đơn vị tính</b></td>
							<td class="align-c" colspan="3"><b>Tháng trước</b></td>
							<td class="align-c" rowspan="2"><b>Số nhập trong tháng</b></td>
							<td class="align-c" colspan="7"><b>Số xuất trong tháng</b></td>
							<td class="align-c" colspan="4"><b>Còn lại cuối tháng</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
						</tr>
						<tr>
                            <td class="align-c"><b>Ở</b></td>
							<td class="align-c"><b>Ở</b></td>
							<td class="align-c"><b>Tổng cộng</b></td>
							<td class="align-c"><b>Tổng cộng</b></td>
							<td class="align-c"><b>Số đã dùng</b></td>
							<td class="align-c"><b>Số xóa bỏ</b></td>
							<td class="align-c"><b>Thiếu hụt khi nhận ở cục</b></td>
							<td class="align-c"><b>Tổn thất được thanh toán</b></td>
							<td class="align-c"><b>Trả lại</b></td>
							<td class="align-c"><b>Số hủy</b></td>
							<td class="align-c"><b>Ở chi cục</b></td>
							<td class="align-c"><b>Ở cán bộ</b></td>
							<td class="align-c"><b>Tổng cộng</b></td>
							<td class="align-c"><b>Trong đó tổn thất chưa thanh toán</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							<td class="align-c"><b>(11)</b></td>
							<td class="align-c"><b>(12)</b></td>
							<td class="align-c"><b>(13)</b></td>
							<td class="align-c"><b>(14)</b></td>
							<td class="align-c"><b>(15)</b></td>
							<td class="align-c"><b>(16)</b></td>
							<td class="align-c"><b>(17)</b></td>
							<td class="align-c"><b>(18)=(7)+(8)-(9)</b></td>
							<td class="align-c"><b>(19)</b></td>
							<td class="align-c"><b>(20)</b></td>
						</tr>
                        <xsl:for-each select="$tkchinh/HoaDon/ChiTietHoaDon">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuAC"/></td>
								<td class="align-l"><xsl:value-of select="tenAC"/></td>
								<td class="align-c"><xsl:value-of select="donViTinh"/></td>
								<td class="number align-r"><xsl:value-of select="tuSoThangTruoc"/></td>
								<td class="number align-r"><xsl:value-of select="denSoThangTruoc"/></td>
								<td class="number align-r"><xsl:value-of select="tongCongThangTruoc"/></td>
								<td class="number align-r"><xsl:value-of select="soNhapTrongThang"/></td>
								<td class="number align-r"><xsl:value-of select="tongCongTrongThang"/></td>
								<td class="number align-r"><xsl:value-of select="soDaDung"/></td>
								<td class="number align-r"><xsl:value-of select="soXoaBo"/></td>
								<td class="number align-r"><xsl:value-of select="thieuHut"/></td>
								<td class="number align-r"><xsl:value-of select="tonThatDuocTToan"/></td>
								<td class="number align-r"><xsl:value-of select="traLai"/></td>
								<td class="number align-r"><xsl:value-of select="soHuy"/></td>
								<td class="number align-r"><xsl:value-of select="oChiCuc"/></td>
								<td class="number align-r"><xsl:value-of select="oCanBo"/></td>
								<td class="number align-r"><xsl:value-of select="tongCongCuoiThang"/></td>
								<td class="number align-r"><xsl:value-of select="tonThatChuaTT"/></td>
								<td class="align-r"><xsl:value-of select="ghiChu"/></td>
							</tr>
						</xsl:for-each>
			</table>
	        <br/>
			<table style="page-break-inside: avoid;width:100%">
				<tr>
				<td>	  
	        <div>Đơn vị cam kết: Việc khai báo trên là đúng sự thật, nếu phát hiện khai sai đơn vị xin chịu trách nhiệm trước pháp luật./.</div><br/>
	        <table>
	        <td style="width:60%"/>
              <td class="align-c" style="width:40%">								
                                    <i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayLapBCao,'yyyy')"/></i><br/>
									<b>ĐẠI DIỆN THEO PHÁP LUẬT</b><br/><i>Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
									<br/>
									<br/>
									<br/>
									<br/><xsl:value-of select="$tkchinh/nguoiDaiDien"/>
									<br/>
			</td>
			</table>
			<div id="sigDiv"/>
			</td>
			</tr>
			</table>
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>