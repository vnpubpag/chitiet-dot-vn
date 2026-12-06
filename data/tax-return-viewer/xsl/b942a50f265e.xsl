<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_PL_01_8_GTGT_TT89">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
					</td>
					<td style="width:27% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
								<xsl:value-of select="$mauTKhai"/>
							</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau"/>) </span>
							</div>
						</div>
					</td>
				</tr>

				<tr>
					<td class="bketitle align-c">
						<b>
							PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG
						</b>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<i>
							(Kèm theo Tờ khai mẫu số mẫu số <xsl:value-of select="$ttkthue/TKhaiThue/moTaBMau"/>)
						</i>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<b>[01b]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
			</table>
			<table class="ttinnnt_table" width="100%">
				<tr>
					<td colspan="3">
						<b>[04] Tên người nộp thuế: </b><xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<b>[05] </b>Mã số thuế: 
							<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
							</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_GTGT_TT89_goi_y">
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

		<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
		<div class="footer_div">
			<table>
				<tr>
					<td width="25%">
						<br/>
						<b>NGƯỜI TRỰC TIẾP THỰC HIỆN <br/> DỊCH VỤ LÀM THỦ TỤC VỀ THUẾ</b>
					</td>
					<td colspan="1" width="30%"/>
					<td width="35%" class="align-c">
						<br/>
						<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
					</td>

				</tr>
				<tr>

					<td width="25%">
						Họ và tên: <br/> <br/>
						Chứng chỉ nghiệp vụ chuyên môn về thuế số:
					</td>
					<td colspan="1" width="30%">
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
						<br/> <br/>
						<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
					</td>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
						<td width="35%" class="align-c">
							<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
							<br/>
							<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td width="35%" style="text-align:center"/>
					</xsl:if>
				</tr>
				<tr>

					<td width="25%"/>
					<td colspan="1" width="30%"/>
					<td width="35%" class="align-c"/>
				</tr>
				<tr>

					<td width="25%"/>
					<td width="35%"/>
					<td colspan="1" width="30%" class="align-c">
						<br/>
						<br/>
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>    
   
    <xsl:param name="nhomPl018VuotGioiHan" select="''"/>
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL1" select="'(Kèm theo tờ khai thuế giá trị gia tăng mẫu số 01/GTGT)'"/>
	  <!-- Phụ lục 01-8_1/GTGT TT89 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_GTGT"/>	
		<xsl:variable name="pl01_1_8" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_2_GTGT"/>
		<xsl:call-template name="tkhaiHeader_PL_01_8_GTGT_TT89">
			<xsl:with-param name="mauTKhai" select="'01-8/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG'"/>
			<xsl:with-param name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l"><b>1. Thông tin đề nghị hoàn</b></div>
                    <table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="2"><b>Kỳ đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Trường hợp đề nghị hoàn thuế</b></td>
							<td class="align-c" rowspan="2"><b>Số tiền đề nghị hoàn</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Từ kỳ</b></td>
							<td class="align-c"><b>Đến kỳ</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
						</tr>						
						<xsl:for-each select="$pl01_1_8/TTinDNHT/CTietTTinDNHT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct2_TuKy_KyKeKhai"/></td>
							  <td class="align-l"><xsl:value-of select="ct3_DenKy_KyKeKhai"/></td>
							  <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-l"><xsl:value-of select="ct6"/></td>
							</tr>
						</xsl:for-each>	
					</table>
				<div class="align-l"><i>2. Thông tin về hóa đơn, chứng từ hàng hóa, dịch vụ mua vào đề nghị hoàn:</i></div>
				<div class="align-l"><i>2.1 Thông tin hóa đơn mua vào</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" rowspan="2"><b>Loại hóa đơn</b></td>
							<td class="align-c" colspan="4"><b>Hoá đơn</b></td>
							<td class="align-c" rowspan="2"><b>Tên người bán</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế người bán</b></td>
							<td class="align-c" rowspan="2"><b>Giá trị HHDV mua vào chưa có thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Thuế suất(%)</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
							<td class="align-c" rowspan="2"><b>Ghi chú</b></td>
							<td class="align-c" rowspan="2"><b>Trạng thái hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Lý do bổ sung hóa đơn</b></td>
							<td class="align-c" rowspan="2"><b>Hồ sơ giải trình đính kèm (nếu có)</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm ký hóa đơn</b></td>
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
						</tr>	
						<tr>
							<td class="align-c"><b/></td>
							<td colspan="14"><b>1. Hóa đơn có ngày lập thuộc kỳ đề nghị hoàn</b></td>
						</tr>
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_TRONG_KY|')">
								<tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$pl01_1_8/HoaDonChungTu/HDCoNgayLap/CTietHDCoNgayLap">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-r"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-r"><xsl:value-of select="so"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									  <td class="align-l"><xsl:value-of select="tenNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>					
									  <td class="align-r"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-l"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-l"><xsl:value-of select="tenLyDoBs"/></td>
									  <td class="align-r"><xsl:value-of select="hoSoGiaiTrinh"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>	
						<tr>
							<td class="align-c"><b/></td>
							<td colspan="14"><b>2. Hóa đơn có ngày lập không thuộc kỳ đề nghị hoàn</b></td>
						</tr>
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HDDT_NGOAI_KY|')">
								<tr><td colspan="15"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$pl01_1_8/HoaDonChungTu/HDCoNlKhongThuocKy/CTietHDCoNlKhongThuocKy">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="tenLoaiHoaDon"/></td>
									  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-r"><xsl:value-of select="kyHieu"/></td>
									  <td class="align-r"><xsl:value-of select="so"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
									  <td class="align-l"><xsl:value-of select="tenNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="mstNguoiBan"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(giaTriHHDV)"/></td>					
									  <td class="align-r"><xsl:value-of select="thueSuat"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
									  <td class="align-l"><xsl:value-of select="ghiChu"/></td>
									  <td class="align-l"><xsl:value-of select="tenTrangThaiHD"/></td>
									  <td class="align-l"><xsl:value-of select="tenLyDoBs"/></td>
									  <td class="align-l"><xsl:value-of select="hoSoGiaiTrinh"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>	
						<tr>
							<td class="align-r" colspan="10"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HoaDonChungTu/tongCt11)"/></b></td>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-c"/>
							<td class="align-c"/>
						</tr>
					</table>
				<div class="align-l"><i>2.2 Thông tin Chứng từ, giấy nộp tiền vào NSNN, biên lai nộp thuế</i></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
							<td class="align-c" colspan="4"><b>Chứng từ nộp thuế</b></td>
							<td class="align-c" rowspan="2"><b>MST bên Việt Nam nộp thay nhà thầu (Nếu có)</b></td>
							<td class="align-c" rowspan="2"><b>Chương</b></td>
							<td class="align-c" rowspan="2"><b>Tiểu mục</b></td>
							<td class="align-c" rowspan="2"><b>Tiền thuế GTGT</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Mẫu số</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày, tháng, năm ký hóa đơn</b></td>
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
						</tr>	
						<tr>
							<td class="align-l" colspan="9"><b>1. Thông tin nộp thuế của CQT</b></td>
						</tr>
						<xsl:for-each select="$pl01_1_8/HoaDonChungTu/ChungTuNopCQT/CTietChungTuNopCQT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-l"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-r"><xsl:value-of select="so"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="mstNopThay"/></td>
							  <td class="align-r"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-l" colspan="9"><b>2. Thông tin nộp thuế của cơ quan Hải quan</b></td>
						</tr>
						<xsl:for-each select="$pl01_1_8/HoaDonChungTu/ChungTuNopHaiQuan/CTietChungTuNopHaiQuan">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="(tenMauSo[normalize-space(.) != ''] | maMauSo[not(../tenMauSo[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-l"><xsl:value-of select="kyHieu"/></td>
							  <td class="align-r"><xsl:value-of select="so"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ngayThangNam,'dd/mm/yyyy')"/></td>
							  <td class="align-l"><xsl:value-of select="mstNopThay"/></td>
							  <td class="align-r"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-r" colspan="8"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HoaDonChungTu/tongCt9)"/></b></td>
						</tr>
					</table>
				<div class="align-l"><i>3. Thông tin xác định số thuế giá trị gia tăng đủ điều kiện hoàn đối với hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất 5%:</i></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Link file</b></td>
						</tr>

						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/TTXacDinhHoan/DsFileDk/CTietDsFileDk">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="stt"/></td>
							  <td class="align-l"><xsl:value-of select="linkFile"/></td>
							</tr>
						</xsl:for-each>	
				</table>
					<div class="align-l"><i>- Về phân bổ thuế GTGT đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5%:</i></div>
					<div class="align-l"><i><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/htRiengGtgtHdsx ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Hạch toán riêng được thuế GTGT đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5%</i></div>
					<div class="align-l"><i><xsl:choose><xsl:when test="$pl01_1_8/TTXacDinhHoan/khongHtRiengGtgtHdsx ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Không hạch toán riêng được thuế GTGT đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5%:</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên chỉ tiêu</b></td>
							<td class="align-c"><b>Số CQT gợi ý</b></td>
							<td class="align-c"><b>Số NNT kê khai</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>1</b></td>
							<td class="align-l">Doanh thu hàng hoá, dịch vụ bán ra chịu thuế suất 5% trong kỳ hoàn thuế</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct4)"/></td>
							<td class="align-r"><xsl:value-of select="$pl01_1_8/TTXacDinhHoan/DTHangHoaDVTK_1/ct5"/></td>
						</tr>
						<tr>
							<td class="align-c"><b>1.1</b></td>
							<td class="align-l">Doanh thu hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% (1.1) = (1) – (1.2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaDVSX_1_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>1.2</b></td>
							<td class="align-l">Doanh thu hoạt động kinh doanh thương mại hàng hóa, cung cấp dịch vụ chịu thuế suất 5%</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DTHangHoaTM_1_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>2</b></td>
							<td class="align-l">Tổng doanh thu của hàng hóa, dịch vụ chịu thuế giá trị gia tăng trong kỳ hoàn thuế</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TongDTHHDV_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>3</b></td>
							<td class="align-l">Tỷ trọng doanh thu hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5%/tổng doanh thu chịu thuế (3) = (1.1) / (2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TyTrongDT_3/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>4</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (4) = (4.1) – (4.2) – (4.3)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGT_4/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>4.1</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của kỳ tính thuế đầu tiên thuộc kỳ hoàn thuế</td>
							<td class="align-l"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>4.2</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>4.3</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào chưa khấu trừ hết kỳ trước chuyển sang của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTChuaKT_4_3/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>5</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ trong kỳ hoàn thuế sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (5) = (5.1) – (5.2) - (5.3)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>5.1</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ trong kỳ hoàn thuế</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_1/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>5.2</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ trong kỳ hoàn thuế của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>5.3</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu vào được khấu trừ của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_5_3/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6</b></td>
							<td class="align-l">Điều chỉnh tăng, giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (6) = (6a) – (6b)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6a</b></td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (6a) = (6.1) –(6.1.1) – (6.1.2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6a/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.1</b></td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.1.1</b></td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.1.2</b></td>
							<td class="align-l">Điều chỉnh tăng số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_1_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6b</b></td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (6b) = (6.2) –(6.2.1) – (6.2.2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6b/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.2</b></td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.2.1</b></td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% hoạt động kinh doanh thương mại) hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>6.2.2</b></td>
							<td class="align-l">Điều chỉnh giảm số thuế giá trị gia tăng khấu trừ của các kỳ trước kỳ hoàn thuế của của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% hạch toán riêng được</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/DcTangGiam_6_2_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>7</b></td>
							<td class="align-l">Thuế giá trị gia tăng nhận bàn giao được khấu trừ trong kỳ (phục vụ cho hàng hóa, dịch vụ 5%)</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_7/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocKT_7/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>8</b></td>
							<td class="align-l">Tổng số thuế giá trị gia tăng đầu vào lũy kế sử dụng đồng thời cho hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% và sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) không hạch toán riêng được (8) = (4) + (5) + (6) + (7) </td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/TongSoThueGTGT_8/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>9</b></td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% (9) = (8) *(3) + (4.3) + (5.3) + (6.1.2)  - (6.2.2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/SoThueGTGT_9/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>10</b></td>
							<td class="align-l">Thuế giá trị gia tăng đầu ra của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại)</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDauRa_10/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDauRa_10/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>11</b></td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) (11) = (8) -(8) *(3) + (4.2) + (5.2) + (6.1.1) –(6.2.1)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDauVao_11/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>12</b></td>
							<td class="align-l">Số thuế giá trị gia tăng phải nộp của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại (12) = (10) – (11)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTPhaiNop_12/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>13</b></td>
							<td class="align-l">Xác định số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% được hoàn như sau:</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocHoan_13/ct3)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDuocHoan_13/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>13.1</b></td>
							<td class="align-l">Trường hợp số thuế giá trị gia tăng phải nộp của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) phát sinh âm ((12) &lt;= 0) thì số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% được hoàn bằng số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% tại chỉ tiêu (9)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTPhaiNop_13_1/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>13.2</b></td>
							<td class="align-l">Trường hợp số thuế giá trị gia tăng phải nộp của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) phát sinh dương ((12) &gt;0) thì số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% được hoàn bằng số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% trừ đi số thuế giá trị gia tăng phải nộp của hoạt động sản xuất, kinh doanh hàng hóa, dịch vụ chịu nhiều mức thuế suất khác (bao gồm hàng hóa chịu thuế suất thuế giá trị gia tăng 5% khâu kinh doanh thương mại) (13.2) = (9) – (12)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTPhaiNop_13_2/ct4)"/></td>
							<td class="align-c"/>
						</tr>
						<tr>
							<td class="align-c"><b>14</b></td>
							<td class="align-l">Số thuế giá trị gia tăng đầu vào của hoạt động sản xuất hàng hóa, cung cấp dịch vụ chịu thuế suất thuế giá trị gia tăng 5% (số nhỏ nhất của (13.1) hoặc (13.2)</td>
							<td class="align-c"/>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/ThueGTGTDauVao_14/ct4)"/></td>
							<td class="align-c"/>
						</tr>
					</table>
				<div class="align-l"><i>Thông tin kê điều chỉnh tăng, giảm thuế giá trị gia tăng còn được khấu trừ của các kỳ trước (nếu có):</i></div>
				<div class="align-l"><i>+ Danh sách các tờ khai có điều chỉnh tăng/giảm trong kỳ hoàn:</i></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh giảm [37]</b></td>
							<td class="align-c"><b>Số thuế Điều chỉnh tăng [38]</b></td>
							<td class="align-c"><b>Lý do điều chỉnh</b></td>
						</tr>

						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/TTXacDinhHoan/DsTKTangGiam/CTietDsTKTangGiam">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-l"><xsl:value-of select="ct6"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-r" colspan="3"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct4_TKTangGiam)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct5_TKTangGiam)"/></b></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l"><i>+ Danh sách các tờ khai có kê khai bổ sung trong kỳ hoàn:</i></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Mã giao dịch điện tử</b></td>
							<td class="align-c"><b>Lần bổ sung</b></td>
							<td class="align-c"><b>Ngày CQT tiếp nhận tờ khai</b></td>
							<td class="align-c"><b>Tăng/Giảm thuế giá trị gia tăng còn phải nộp trong kỳ [40]</b></td>
							<td class="align-c"><b>Tăng/giảm thuế giá trị gia tăng còn được khấu trừ chuyển kỳ sau [43]</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
						</tr>	
						<xsl:for-each select="$pl01_1_8/TTXacDinhHoan/DsTKCoBS/CTietDsTKCoBS">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							  <td class="align-l"><xsl:value-of select="ct7"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-r"><b>Tổng cộng</b></td>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct5_TKCoBS)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/TTXacDinhHoan/tong_ct6_TKCoBS)"/></b></td>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l"><i>4. Hình thức đề nghị hoàn trả:</i></div>
				<div class="align-l"><i>a) Bù trừ cho khoản phải nộp NSNN:</i></div>
				<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Mã số thuế</b></td>
							<td class="align-c"><b>Mã định danh khoản phải nộp (nếu có)</b></td>
							<td class="align-c"><b>Cơ quan quản lý
thu</b></td>
							<td class="align-c"><b>Địa bàn hành chính</b></td>
							<td class="align-c"><b>Tiểu mục</b></td>
							<td class="align-c"><b>Kỳ thuế</b></td>
							<td class="align-c"><b>Số tiền đề nghị bù trừ (VNĐ)</b></td>
							<td class="align-c"><b>Số tiền bù trừ với số thuế phát sinh của kỳ tính thuế tiếp theo</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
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
						</tr>	
						<xsl:for-each select="$pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/CTietBuTru">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="ct1"/></td>
							  <td class="align-l"><xsl:value-of select="ct2_mst"/></td>
							  <td class="align-l"><xsl:value-of select="ct3"/></td>
							  <td class="align-l"><xsl:value-of select="ct4_ten"/></td>
							  <td class="align-l"><xsl:value-of select="ct4a"/></td>
							  <td class="align-l"><xsl:value-of select="(ct5_ten[normalize-space(.) != ''] | ct5_ma[not(../ct5_ten[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-c"><xsl:value-of select="ct6_KyKeKhai"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							  <td class="align-l"><xsl:value-of select="ct9"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-r"><b>Tổng cộng</b></td>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"/>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/tongCot7)"/></b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/BuTruChoKhoanPNop/tongCot8)"/></b></td>
							<td class="align-r"/>
							<td class="align-r"/>
						</tr>
					</table>
				<div class="align-l"><i>b) Hoàn trả trực tiếp: </i><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/soTienHoan)"/> đồng.</div>
				<div class="align-l"><i>Hình thức hoàn trả: </i></div>
				<div class="align-l">Tên chủ tài khoản: <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/tenChuTaiKhoan"/></div>
				<div class="align-l">Tài khoản số: <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiKhoanSo"/></div>
				<div class="align-l">Tại Ngân hàng (KBNN): <xsl:value-of select="$pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/taiNganHang_ten"/></div>
			</div>

		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_01_GTGT_TT89_goi_y"/>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>			
	</xsl:template>		
</xsl:stylesheet>