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
  
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Kèm theo Thông tư số 89/2026/TT-BTC ngày 30 tháng 6 năm 2026 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:variable name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
	  <!-- Phụ lục 01-8_3/GTGT TT89 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_3_GTGT"/>	
		<xsl:variable name="pl01_1_8" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_8_3_GTGT"/>
		<xsl:call-template name="tkhaiHeader_PL_01_8_GTGT_TT89">
			<xsl:with-param name="mauTKhai" select="'01-8/GTGT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'PHỤ LỤC THÔNG TIN ĐỀ NGHỊ HOÀN THUẾ GIÁ TRỊ GIA TĂNG'"/>
			<xsl:with-param name="ghiChuPL1" select="'(Kèm theo Tờ khai mẫu số 01/GTGT)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
				<div class="align-l"><i>1. Thông tin đề nghị hoàn</i></div>
				<div class="align-l">- Thông tin quyết định giải thể: Số <xsl:value-of select="$pl01_1_8/quyetDinhGtSo"/> Ngày <xsl:value-of select="ihtkk:stringDatetime($pl01_1_8/quyetDinhGtNgay,'dd/mm/yyyy')"/></div>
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
				<div class="align-l"><i>2.1 Thông tin hóa đơn mua vào (Không bắt buộc)</i></div>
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
							<td class="align-l"><b/></td>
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
									  <td class="align-l"><xsl:value-of select="hoSoGiaiTrinh"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>	
						<tr>
							<td class="align-l"><b/></td>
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
				<div class="align-l"><i>2.2 Thông tin Chứng từ, giấy nộp tiền vào NSNN, biên lai nộp thuế (Không bắt buộc)</i></div>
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
							  <td class="align-l"><xsl:value-of select="(tenChuong[normalize-space(.) != ''] | maChuong[not(../tenChuong[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-r"><xsl:value-of select="(tenTieuMuc[normalize-space(.) != ''] | maTieuMuc[not(../tenTieuMuc[normalize-space(.) != ''])])[1]"/></td>
							  <td class="align-l"><xsl:value-of select="ihtkk:formatNumber(tienThueGTGT)"/></td>
							</tr>
						</xsl:for-each>	
						<tr>
							<td class="align-r" colspan="8"><b>Tổng cộng</b></td>
							<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HoaDonChungTu/tongCt9)"/></b></td>
						</tr>
					</table>

				<div class="align-l"><i>2.3 Danh sách tờ khai hải quan đã thông quan (Không bắt buộc)</i></div>
					<div class="align-l"><i><xsl:choose test="$pl01_1_8/DsToKhaiHQ/nntKhongCoTKHQ ='true'"><xsl:when test="$pl01_1_8/DsToKhaiHQ/nntKhongCoTKHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> NNT thuộc trường hợp không có tờ khai hải quan</i></div>
					<div class="align-l"><i>- Thông tin chung xuất khẩu:</i></div>
					<div class="align-l"><i>+ Loại hình xuất khẩu: </i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsLoaiHinhXK/CTietDsLoaiHinhXK/tenLoaiHinhXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>+ Ngành nghề xuất khẩu:</i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsNganhNgheXK/CTietDsNganhNgheXK/tenNganhNgheXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>+ Điều kiện về xuất khẩu tại địa bàn hoạt động của hải quan:</i></div>
					<div class="align-l"><i><xsl:choose test="$pl01_1_8/DsToKhaiHQ/xuatKhauDBHQ ='true'"><xsl:when test="$pl01_1_8/DsToKhaiHQ/xuatKhauDBHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Xuất khẩu tại địa bàn hoạt động của hải quan</i></div>
					<div class="align-l"><i><xsl:choose test="$pl01_1_8/DsToKhaiHQ/khongXuatKhauDBHQ ='true'"><xsl:when test="$pl01_1_8/DsToKhaiHQ/khongXuatKhauDBHQ ='true'">[x]</xsl:when><xsl:otherwise>[]</xsl:otherwise></xsl:choose> Không xuất khẩu tại địa bàn hoạt động của hải quan.</i></div>
					<div class="align-l"><i>+ Cửa khẩu xuất khẩu: </i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsCuaKhauXK/CTietDsCuaKhauXK/tenCuaKhauXK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>+ Hàng hoá, dịch vụ xuất khẩu:</i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsHHDichVuXk/CTietDsHHDichVuXk/tenHHDichVuXk[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>+ Nước nhập khẩu hàng hoá dịch vụ:</i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsQuocGiaNK/CTietDsQuocGiaNK/tenQuocGiaNK[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>+ Địa điểm xếp hàng:</i> <xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DsDiaDiemXH/CTietDsDiaDiemXH/tenDiaDiemXH[normalize-space(.) != '']"><xsl:if test="position() &gt; 1">, </xsl:if><xsl:value-of select="."/></xsl:for-each></div>
					<div class="align-l"><i>- Thông tin chi tiết tờ khai hải quan đã thông quan:</i></div>
					<table class="tkhai_table">
						<tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Mã loại hình</b></td>
							<td class="align-c"><b>Tờ khai số</b></td>
							<td class="align-c"><b>Ngày đăng ký</b></td>
							<td class="align-c"><b>Nước nhập khẩu</b></td>
							<td class="align-c"><b>Loại tiền</b></td>
							<td class="align-c"><b>Trị giá Ngoại tệ</b></td>
							<td class="align-c"><b>Tỷ giá</b></td>
							<td class="align-c"><b>Trị giá Đồng Việt Nam</b></td>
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
						<xsl:choose>
							<xsl:when test="contains($nhomPl018VuotGioiHan, '|HUB|')">
								<tr><td colspan="10"><b>NNT xem trên chức năng ứng dụng để được hỗ trợ với dữ liệu lớn.</b></td></tr>
							</xsl:when>
							<xsl:otherwise>
								<xsl:for-each select="$pl01_1_8/DsToKhaiHQ/DSToKhaiTQ/CTietDSToKhaiTQ">
											<xsl:variable name="currentRows" select="position()"/>
									<tr>
									  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
									  <td class="align-l"><xsl:value-of select="(ct2_ten[normalize-space(.) != ''] | ct2_ma[not(../ct2_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-l"><xsl:value-of select="ct3"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:stringDatetime(ct4,'dd/mm/yyyy')"/></td>
									  <td class="align-r"><xsl:value-of select="(ct5_ten[normalize-space(.) != ''] | ct5_ma[not(../ct5_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-l"><xsl:value-of select="(ct6_ten[normalize-space(.) != ''] | ct6_ma[not(../ct6_ten[normalize-space(.) != ''])])[1]"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
									  <td class="align-l"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
									  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>			
									  <td class="align-l"><xsl:value-of select="ct10"/></td>
									</tr>
								</xsl:for-each>
							</xsl:otherwise>
						</xsl:choose>	
					</table>
				<div class="align-l"><i>3. Thông tin xác định số thuế giá trị gia tăng đủ điều kiện hoàn: </i></div>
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
							  <td class="align-c"><xsl:value-of select="ct6KyKeKhai"/></td>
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
						</tr>
					</table>
				<div class="align-l"><i>b) Hoàn trả trực tiếp: </i> <xsl:value-of select="ihtkk:formatNumber($pl01_1_8/HThucDNHT/HoanTraTrucTiep/HinhThucHoanTra/soTienHoan)"/> đồng.</div>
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