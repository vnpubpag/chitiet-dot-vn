<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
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
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader-DK_02TNDN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Dầu thô: [<xsl:if test="$tkchinh/LoaiDauKhi/ct01 = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/ct01 = '1' ">x</xsl:if>]      
                        <b>[02]</b> Condensate: [<xsl:if test="$tkchinh/LoaiDauKhi/ct02 = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/ct02 = '1' ">x</xsl:if>]     
                        <b>[03]</b> Khí thiên nhiên: [<xsl:if test="$tkchinh/LoaiDauKhi/ct03 = 'true' ">x</xsl:if> <xsl:if test="$tkchinh/LoaiDauKhi/ct03 = '1' ">x</xsl:if>] 
                        
                    </td>
				</tr>

				<tr>
					<td class="align-c">
						<b>[04]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[05]</b> Lần đầu: [X] <b>[06] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[05]</b> Lần đầu: [ ] <b>[06] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[07] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[08] Mã số thuế: </b>
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[09] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[10]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
								</td>
								<td colspan="2">
									<b>[11]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[12] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
								</td>
								<td>
									<b>[13] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
								</td>
								<td>
									<b>[14]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									<b>[15] </b> Hợp đồng dầu khí lô: <xsl:value-of select="$tkchinh/ct15"/>
								</td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<br/>
										<b>[16] Tên đơn vị được uỷ quyền</b> [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc <b> Đại lý thuế</b> [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/tenDonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' ">
												<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
											</xsl:if>
										
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[17] Mã số thuế: </b>
										<xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
									</td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
									</td>
									<td>
										<b>[22]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
									</td>
									<td>
										<b>[23]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
									</td>
								</tr>
								<tr>
									<td>
										<b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
									</td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
									</td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
										<br/>
										<b>[16] Tên đơn vị được uỷ quyền</b> [<xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' "> X </xsl:if>] hoặc <b>Đại lý thuế </b>[<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> X </xsl:if>]: 
                                            <xsl:if test="$tkchinh/LoaiHinhUyQuyen/donViUyQuyen = 'true' ">
												<xsl:value-of select="$tkchinh/tenDonViUyQuyen"/>
											</xsl:if>
											<xsl:if test="$tkchinh/LoaiHinhUyQuyen/daiLyThue = 'true' "> </xsl:if>
										
									</td>
								</tr>
								<tr>
									<td colspan="3">
										<b>[17] Mã số thuế: </b>
									</td>
								</tr>
								<tr colspan="3">
									<td>
										<b>[18]</b> Địa chỉ: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[19]</b> Quận/Huyện:
                                    </td>
									<td colspan="2">
										<b>[20] </b>Tỉnh/Thành phố:
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[21]</b> Điện thoại: 
                                    </td>
									<td>
										<b>[22]</b> Fax: 
                                    </td>
									<td>
										<b>[23]</b> E-mail: 
                                    </td>
								</tr>
								<tr>
									<td>
										<b>[24] </b> Hợp đồng uỷ quyền hoặc Hợp đồng đại lý thuế, số:  
                                    </td>
									<td colspan="2"> Ngày:
                                    </td>
								</tr>
							</xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
		<div class="giahan_div">
			<xsl:if test="$ttkthue/TKhaiThue/giaHan">
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
					<table>
						<tr>
							<td>[X]Gia hạn
                            </td>
						</tr>
						<tr>
							<td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
							</td>
						</tr>
					</table>
				</xsl:if>
				<xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
					<table>
						<tr>
							<td>[]Gia hạn
                            </td>
						</tr>
					</table>
				</xsl:if>
			</xsl:if>
		</div>
	</xsl:template>
	<xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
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
					Chứng chỉ hành nghề số:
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 36/2016/TT-BTC  ngày 26/02/2016 của  Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="' '"/>
		<xsl:call-template name="tkhaiHeader-DK_02TNDN">
			<xsl:with-param name="mauTKhai" select="'02/TNDN-DK'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="ghuchuTK" select="''"/>
		</xsl:call-template>
		<div class="ndungtkhai_div">
			<div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Đơn vị tính</b></td>
						<td class="align-c"><b>Giá trị</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
					</tr>
					<tr>
						<td class="align-c"><b>A</b></td>
						<td><b>Xác định thu nhập chịu thuế theo thuế suất hợp đồng dầu khí</b></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">1</td>
						<td class="align-l">Tổng doanh thu chịu thuế TNDN trong kỳ tính thuế</td>
						<td class="align-c">[25]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct25"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">2</td>
						<td class="align-l">Tổng chi phí được phép thu hồi lũy kế</td>
						<td class="align-c">[26]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct26"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">3</td>
						<td class="align-l">Chi phí được trừ khi xác định thu nhập chịu thuế: [27] = [27a]+[27b]</td>
						<td class="align-c">[27]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct27"/>
						</td>
					</tr>
					<tr><i>
						<td class="align-c">3.1</td>
						<td class="align-l">  + Chi phí được phép thu hồi trong năm quyết toán</td>
						<td class="align-c">[27a]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct27a"/>
						</td></i>
					</tr>
					<tr><i>
						<td class="align-c">3.2</td>
						<td class="align-l"> + Chi phí được trừ khác</td>
						<td class="align-c">[27b]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct27b"/>
						</td></i>
					</tr>
					<tr>
						<td class="align-c">4</td>
						<td class="align-l">Tổng chi phí đã thu hồi luỹ kế đến hết năm quyết toán</td>
						<td class="align-c">[28]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct28"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">5</td>
						<td class="align-l">Tổng chi phí còn được phép thu hồi chuyển sang kỳ sau [29]=[26]-[28]</td>
						<td class="align-c">[29]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct29"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">6</td>
						<td class="align-l">Thu nhập từ hoạt động dầu khí [30]=[25]-[27]</td>
						<td class="align-c">[30]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct30"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">7</td>
						<td class="align-l">Thu nhập khác liên quan trực tiếp đến hoạt động dầu khí</td>
						<td class="align-c">[31]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct31"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">8</td>
						<td class="align-l">Tổng thu nhập chịu thuế [32]=[30]+[31]</td>
						<td class="align-c">[32]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct32"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">9</td>
						<td class="align-l">Thuế suất thuế TNDN hoạt động dầu khí </td>
						<td class="align-c">[33]</td>
						<td class="align-c">%</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct33"/>
						</td>
					</tr>
					<tr>
						<td class="align-c"><b>B</b></td>
						<td><b>Xác định thu nhập chịu thuế hoạt động khác</b></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">10</td>
						<td class="align-l">Thu nhập chịu thuế hoạt động khác</td>
						<td class="align-c">[34]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct34"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">11</td>
						<td class="align-l">Thuế suất thuế TNDN hoạt động khác </td>
						<td class="align-c">[35]</td>
						<td class="align-c">%</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct35"/>
						</td>
					</tr>
					<tr>
						<td class="align-c"><b>C</b></td>
						<td><b>Xác định thuế TNDN phải nộp</b></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
						<td class="align-c"><b/></td>
					</tr>
					<tr>
						<td class="align-c">12</td>
						<td class="align-l">Số thuế thu nhập doanh nghiệp phải nộp [36]=[32]x[33]+[34]x[35]</td>
						<td class="align-c">[36]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct36"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">13</td>
						<td class="align-l">Số thuế thu nhập doanh nghiệp được miễn hoặc giảm </td>
						<td class="align-c">[37]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct37"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">14</td>
						<td class="align-l">Số thuế thu nhập doanh nghiệp phải nộp theo quyết toán [38]=[36]-[37]</td>
						<td class="align-c">[38]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct38"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">15</td>
						<td class="align-l">Số thuế thu nhập doanh nghiệp tạm tính đã kê khai trong kỳ</td>
						<td class="align-c">[39]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct39"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">16</td>
						<td class="align-l">Chênh lệch giữa số thuế thu nhập doanh nghiệp nộp theo quyết toán đã kê khai  [40]=[38]-[39]</td>
						<td class="align-c">[40]</td>
						<td class="align-c">USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct40"/>
						</td>
					</tr>
					<tr>
						<td class="align-c">17</td>
						<td class="align-l">Tỷ giá quy đổi</td>
						<td class="align-c">[41]</td>
						<td class="align-c">VND/USD</td>
						<td class="number align-r">
							<xsl:value-of select="$tkchinh/ct41"/>
						</td>
					</tr>
				</table>
			</div>
		</div>
		<table style="page-break-inside: avoid;" width="100%">
			<tr>
				<td>
					<xsl:call-template name="tkhaiFooter"/>
					<div class="ghichu">
						<div><i><b><u>Ghi chú:</u></b></i></div><br/>
						<div>
							<i>- Chỉ tiêu [07]: Tên người nộp thuế là tên người điều hành, doanh nghiệp liên doanh hoặc công ty điều hành chung được các bên nhà thầu tham gia trong HĐDK ủy quyền thực hiện kê khai các khoản thuế phát sinh theo quy định.   </i><br/>
							<i>- Trường hợp một NNT khai thác đồng thời dầu thô, condensate và khí thiên nhiên thì kê khai thành từng tờ khai riêng biệt.</i><br/>
							<i>- TNDN: Thu nhập doanh nghiệp; USD: Đô la Mỹ; VND: Đồng Việt Nam.               </i><br/>
						</div>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>